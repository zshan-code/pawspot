import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart' show Value;

import '../../../../core/db/app_database.dart';
import '../../../../core/security/password_hasher.dart';
import '../../../../core/storage/secure_store.dart';
import '../../../../core/utils/app_validators.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_user.dart';
import 'daos/auth_dao.dart';

/// Local implementation of [AuthRepository].
///
/// Session tokens live in the platform keystore, never in SQLite or
/// shared_preferences. Only PBKDF2 hashes are stored in the database.
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required AppDatabase database,
    required this.hasher,
    required this.secureStore,
  }) : _dao = database.authDao;

  final AuthDao _dao;
  final PasswordHasher hasher;
  final SecureStore secureStore;

  static const String currentTokenKey = 'pawspot.session.current';
  static String accountTokenKey(int userId) =>
      'pawspot.session.account.$userId';

  static const int maxSavedAccounts = 3;

  @override
  Future<AuthUser> signUp(SignUpRequest request) async {
    final name = request.name.trim();
    final email = AppValidators.normalizeEmail(request.email);
    final phone = AppValidators.normalizePhone(request.phone);

    _ensureValid(AppValidators.name(name));
    _ensureValid(AppValidators.email(email));
    _ensureValid(AppValidators.phone(request.phone));
    _ensureValid(AppValidators.password(request.password));

    final existing = await _dao.userByEmail(email);
    if (existing != null) {
      throw const AuthFailure('An account with that email already exists.');
    }

    final credential = await hasher.create(request.password);
    final now = DateTime.now();
    final id = await _dao.insertUser(
      UsersCompanion.insert(
        name: name,
        email: email,
        phone: phone,
        passwordHash: credential.hash,
        passwordSalt: credential.salt,
        passwordIterations: credential.iterations,
        createdAt: now,
        lastActiveAt: Value(now),
      ),
    );
    return _startSession(id);
  }

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    final normalized = AppValidators.normalizeEmail(email);
    final user = await _dao.userByEmail(normalized);
    if (user == null) {
      throw const AuthFailure('Email or password is incorrect.');
    }
    final valid = await hasher.verify(
      password,
      PasswordHash(
        hash: user.passwordHash,
        salt: user.passwordSalt,
        iterations: user.passwordIterations,
      ),
    );
    if (!valid) {
      throw const AuthFailure('Email or password is incorrect.');
    }
    return _startSession(user.id);
  }

  @override
  Future<AuthUser?> restoreSession() async {
    final token = await secureStore.read(currentTokenKey);
    if (token == null || token.isEmpty) return null;

    final session = await _dao.sessionByToken(token);
    if (session == null) {
      await secureStore.delete(currentTokenKey);
      return null;
    }
    final user = await _dao.userById(session.userId);
    if (user == null) {
      await secureStore.delete(currentTokenKey);
      return null;
    }

    final now = DateTime.now();
    await _dao.touchSession(token, now);
    await _dao.touchUser(user.id, now);
    await _dao.saveDevice(user.id, now);
    await secureStore.write(accountTokenKey(user.id), token);
    return _toUser(user);
  }

  @override
  Future<void> signOut() async {
    // The per-account token stays so the switcher can bring this account back
    // without a password. Only the "active session" pointer is cleared.
    await secureStore.delete(currentTokenKey);
  }

  @override
  Future<List<SavedAccount>> savedAccounts({
    required int? currentUserId,
  }) async {
    final devices = await _dao.allDevices();
    final accounts = <SavedAccount>[];
    for (final device in devices.take(maxSavedAccounts)) {
      final user = await _dao.userById(device.userId);
      if (user == null) continue;
      accounts.add(
        SavedAccount(
          user: _toUser(user),
          lastUsedAt: device.lastUsedAt,
          isCurrent: user.id == currentUserId,
        ),
      );
    }
    return accounts;
  }

  @override
  Future<AuthUser> switchTo(int userId) async {
    final token = await secureStore.read(accountTokenKey(userId));
    if (token == null || token.isEmpty) {
      await _dao.deleteDevice(userId);
      throw const AuthFailure('Sign in again to use this account.');
    }

    final session = await _dao.sessionByToken(token);
    final user = await _dao.userById(userId);
    if (session == null || user == null) {
      await secureStore.delete(accountTokenKey(userId));
      await _dao.deleteDevice(userId);
      throw const AuthFailure('Sign in again to use this account.');
    }

    final now = DateTime.now();
    await secureStore.write(currentTokenKey, token);
    await _dao.touchSession(token, now);
    await _dao.touchUser(user.id, now);
    await _dao.saveDevice(user.id, now);
    await _pruneDevices();
    return _toUser(user);
  }

  @override
  Future<void> removeSavedAccount(int userId) async {
    final token = await secureStore.read(accountTokenKey(userId));
    if (token != null) {
      await _dao.deleteSession(token);
      await secureStore.delete(accountTokenKey(userId));
      final current = await secureStore.read(currentTokenKey);
      if (current == token) {
        await secureStore.delete(currentTokenKey);
      }
    }
    await _dao.deleteDevice(userId);
  }

  @override
  Future<AuthUser> updateAvatar(int userId, String? avatarPath) async {
    await _dao.updateUserAvatar(userId, avatarPath);
    final user = await _dao.userById(userId);
    if (user == null) throw const AuthFailure('This account no longer exists.');
    return _toUser(user);
  }

  Future<AuthUser> _startSession(int userId) async {
    final user = await _dao.userById(userId);
    if (user == null) throw const AuthFailure('This account no longer exists.');

    final token = _newToken();
    final now = DateTime.now();
    await _dao.insertSession(
      SessionsCompanion.insert(
        token: token,
        userId: userId,
        createdAt: now,
        lastUsedAt: now,
      ),
    );
    await secureStore.write(currentTokenKey, token);
    await secureStore.write(accountTokenKey(userId), token);
    await _dao.saveDevice(userId, now);
    await _dao.touchUser(userId, now);
    await _pruneDevices();
    return _toUser(user);
  }

  /// Keeps the switcher to the three most recent accounts and removes the
  /// keystore tokens of accounts that fall off the list.
  Future<void> _pruneDevices() async {
    final devices = await _dao.allDevices();
    for (final device in devices.skip(maxSavedAccounts)) {
      await _dao.deleteDevice(device.userId);
      await secureStore.delete(accountTokenKey(device.userId));
    }
  }

  static String _newToken() {
    final random = Random.secure();
    final bytes = List<int>.generate(32, (_) => random.nextInt(256));
    return base64UrlEncode(bytes).replaceAll('=', '');
  }

  static void _ensureValid(String? error) {
    if (error != null) throw AuthFailure(error);
  }

  static AuthUser _toUser(User user) {
    return AuthUser(
      id: user.id,
      name: user.name,
      email: user.email,
      phone: user.phone,
      createdAt: user.createdAt,
      avatarPath: user.avatarPath,
    );
  }
}

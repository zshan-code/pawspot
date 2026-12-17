import 'package:pawspot/features/auth/domain/auth_repository.dart';
import 'package:pawspot/features/auth/domain/auth_user.dart';

/// In-memory auth repository for controller and widget tests.
class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({
    required List<AuthUser> users,
    int? currentUserId,
    this.password = 'Pawspot123',
  }) : _users = {for (final user in users) user.id: user},
       _currentUserId = currentUserId {
    if (currentUserId != null) {
      _recent.insert(0, currentUserId);
    }
    for (final user in users) {
      if (user.id != currentUserId) _recent.add(user.id);
    }
  }

  final Map<int, AuthUser> _users;
  final List<int> _recent = [];
  int? _currentUserId;
  final String password;

  int signInCalls = 0;
  int savedAccountsCalls = 0;

  AuthUser? get currentUser =>
      _currentUserId == null ? null : _users[_currentUserId];

  @override
  Future<AuthUser> signIn({
    required String email,
    required String password,
  }) async {
    signInCalls++;
    AuthUser? user;
    for (final candidate in _users.values) {
      if (candidate.email == email.toLowerCase()) {
        user = candidate;
        break;
      }
    }
    if (user == null || password != this.password) {
      throw const AuthFailure('Email or password is incorrect.');
    }
    _currentUserId = user.id;
    _touch(user.id);
    return user;
  }

  @override
  Future<AuthUser> signUp(SignUpRequest request) async {
    final id =
        (_users.keys.isEmpty
            ? 0
            : _users.keys.reduce((a, b) => a > b ? a : b)) +
        1;
    final user = AuthUser(
      id: id,
      name: request.name,
      email: request.email.toLowerCase(),
      phone: request.phone,
      createdAt: DateTime(2026),
    );
    _users[id] = user;
    _currentUserId = id;
    _touch(id);
    return user;
  }

  @override
  Future<AuthUser?> restoreSession() async => currentUser;

  @override
  Future<void> signOut() async => _currentUserId = null;

  @override
  Future<List<SavedAccount>> savedAccounts({
    required int? currentUserId,
  }) async {
    savedAccountsCalls++;
    final now = DateTime(2026);
    return _recent
        .where(_users.containsKey)
        .take(3)
        .map(
          (id) => SavedAccount(
            user: _users[id]!,
            lastUsedAt: now,
            isCurrent: id == currentUserId,
          ),
        )
        .toList();
  }

  @override
  Future<AuthUser> switchTo(int userId) async {
    final user = _users[userId];
    if (user == null) {
      throw const AuthFailure('Sign in again to use this account.');
    }
    _currentUserId = user.id;
    _touch(user.id);
    return user;
  }

  @override
  Future<void> removeSavedAccount(int userId) async {
    _recent.remove(userId);
    _users.remove(userId);
    if (_currentUserId == userId) {
      _currentUserId = null;
    }
  }

  @override
  Future<AuthUser> updateAvatar(int userId, String? avatarPath) async {
    final user = _users[userId];
    if (user == null) throw const AuthFailure('This account no longer exists.');
    final updated = user.copyWith(avatarPath: avatarPath);
    _users[userId] = updated;
    return updated;
  }

  void _touch(int id) {
    _recent
      ..remove(id)
      ..insert(0, id);
    while (_recent.length > 3) {
      _recent.removeLast();
    }
  }
}

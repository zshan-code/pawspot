import 'package:drift/drift.dart';

import '../../../../core/db/app_database.dart';
import '../../../../core/db/tables.dart';

part 'auth_dao.g.dart';

/// All account reads and writes. Kept deliberately small so the repository
/// owns session/token policy and the DAO owns SQL.
@DriftAccessor(tables: [Users, Sessions, SavedDevices])
class AuthDao extends DatabaseAccessor<AppDatabase> with _$AuthDaoMixin {
  AuthDao(super.db);

  Future<User?> userByEmail(String email) {
    return (select(
      users,
    )..where((t) => t.email.equals(email))).getSingleOrNull();
  }

  Future<User?> userById(int id) {
    return (select(users)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertUser(UsersCompanion companion) {
    return into(users).insert(companion);
  }

  Future<void> updateUserAvatar(int userId, String? path) {
    return (update(users)..where((t) => t.id.equals(userId))).write(
      UsersCompanion(avatarPath: Value(path)),
    );
  }

  Future<void> updateUserName(int userId, String name) {
    return (update(users)..where((t) => t.id.equals(userId))).write(
      UsersCompanion(name: Value(name)),
    );
  }

  Future<void> updatePhone(int userId, String phone) {
    return (update(users)..where((t) => t.id.equals(userId))).write(
      UsersCompanion(phone: Value(phone)),
    );
  }

  Future<void> touchUser(int userId, DateTime at) {
    return (update(users)..where((t) => t.id.equals(userId))).write(
      UsersCompanion(lastActiveAt: Value(at)),
    );
  }

  Future<int> userCount() async {
    final count = users.id.count();
    final row = await (selectOnly(users)..addColumns([count])).getSingle();
    return row.read(count) ?? 0;
  }

  Future<List<User>> allUsers() => select(users).get();

  Future<void> insertSession(SessionsCompanion companion) {
    return into(sessions).insert(companion);
  }

  Future<Session?> sessionByToken(String token) {
    return (select(
      sessions,
    )..where((t) => t.token.equals(token))).getSingleOrNull();
  }

  Future<void> touchSession(String token, DateTime at) {
    return (update(sessions)..where((t) => t.token.equals(token))).write(
      SessionsCompanion(lastUsedAt: Value(at)),
    );
  }

  Future<void> deleteSession(String token) {
    return (delete(sessions)..where((t) => t.token.equals(token))).go();
  }

  Future<void> saveDevice(int userId, DateTime at) {
    return into(savedDevices).insert(
      SavedDevicesCompanion.insert(userId: userId, lastUsedAt: at),
      onConflict: DoUpdate(
        (_) => SavedDevicesCompanion(lastUsedAt: Value(at)),
        target: [savedDevices.userId],
      ),
    );
  }

  Future<SavedDevice?> deviceForUser(int userId) {
    return (select(
      savedDevices,
    )..where((t) => t.userId.equals(userId))).getSingleOrNull();
  }

  Future<List<SavedDevice>> allDevices() {
    return (select(savedDevices)..orderBy([
          (t) => OrderingTerm.desc(t.lastUsedAt),
          (t) => OrderingTerm.desc(t.id),
        ]))
        .get();
  }

  Future<void> deleteDevice(int userId) {
    return (delete(savedDevices)..where((t) => t.userId.equals(userId))).go();
  }
}

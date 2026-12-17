import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/core/db/app_database.dart';
import 'package:pawspot/core/security/password_hasher.dart';
import 'package:pawspot/core/storage/secure_store.dart';
import 'package:pawspot/features/auth/data/auth_repository_impl.dart';
import 'package:pawspot/features/auth/domain/auth_user.dart';

void main() {
  late AppDatabase database;
  late InMemorySecureStore secureStore;
  late AuthRepositoryImpl repository;
  const hasher = PasswordHasher(iterations: 1000, runInBackground: false);

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    secureStore = InMemorySecureStore();
    repository = AuthRepositoryImpl(
      database: database,
      hasher: hasher,
      secureStore: secureStore,
    );
  });

  tearDown(() async {
    await database.close();
  });

  const password = 'Pawspot123';

  SignUpRequest requestFor(String name, String email, String phone) {
    return SignUpRequest(
      name: name,
      email: email,
      phone: phone,
      password: password,
    );
  }

  test('sign up stores a salted hash, never the password', () async {
    final user = await repository.signUp(
      requestFor('Amara Khan', 'amara@pawspot.pk', '03001234567'),
    );

    expect(user.email, 'amara@pawspot.pk');
    expect(user.phone, '03001234567');

    final row = await database.select(database.users).getSingle();
    expect(row.passwordHash, isNot(contains(password)));
    expect(row.passwordSalt, isNotEmpty);
    expect(row.passwordIterations, 1000);
    expect(row.lastActiveAt, isNotNull);

    final stored = PasswordHash(
      hash: row.passwordHash,
      salt: row.passwordSalt,
      iterations: row.passwordIterations,
    );
    expect(await hasher.verify(password, stored), isTrue);

    expect(
      await secureStore.read(AuthRepositoryImpl.currentTokenKey),
      isNotNull,
    );
    expect(
      await secureStore.read(AuthRepositoryImpl.accountTokenKey(user.id)),
      isNotNull,
    );
  });

  test('email is normalized and duplicates are rejected', () async {
    await repository.signUp(
      requestFor('Amara Khan', '  Amara@Pawspot.pk ', '03001234567'),
    );

    expect(
      () => repository.signUp(
        requestFor('Someone Else', 'amara@pawspot.pk', '03211234567'),
      ),
      throwsA(isA<AuthFailure>()),
    );
  });

  test(
    'sign in accepts the right password and rejects the wrong one',
    () async {
      final created = await repository.signUp(
        requestFor('Amara Khan', 'amara@pawspot.pk', '03001234567'),
      );
      await repository.signOut();

      final signedIn = await repository.signIn(
        email: 'AMARA@pawspot.pk',
        password: password,
      );
      expect(signedIn.id, created.id);

      await repository.signOut();
      expect(
        () => repository.signIn(
          email: 'amara@pawspot.pk',
          password: 'Wrongpass1',
        ),
        throwsA(isA<AuthFailure>()),
      );
      expect(
        () => repository.signIn(email: 'nobody@pawspot.pk', password: password),
        throwsA(isA<AuthFailure>()),
      );
    },
  );

  test('session restores after a cold start and clears on sign out', () async {
    final created = await repository.signUp(
      requestFor('Amara Khan', 'amara@pawspot.pk', '03001234567'),
    );

    final restored = await repository.restoreSession();
    expect(restored?.id, created.id);

    await repository.signOut();
    expect(await repository.restoreSession(), isNull);
  });

  test(
    'saved accounts keep three most recent and switch without password',
    () async {
      final amara = await repository.signUp(
        requestFor('Amara Khan', 'amara@pawspot.pk', '03001234567'),
      );
      final bilal = await repository.signUp(
        requestFor('Bilal Ahmed', 'bilal@pawspot.pk', '03211234567'),
      );
      final sana = await repository.signUp(
        requestFor('Sana Malik', 'sana@pawspot.pk', '03331234567'),
      );
      final usman = await repository.signUp(
        requestFor('Usman Raza', 'usman@pawspot.pk', '03451234567'),
      );

      final saved = await repository.savedAccounts(currentUserId: usman.id);
      expect(saved.length, 3);
      expect(saved.map((account) => account.user.id), [
        usman.id,
        sana.id,
        bilal.id,
      ]);
      expect(saved.first.isCurrent, isTrue);
      expect(
        await secureStore.read(AuthRepositoryImpl.accountTokenKey(amara.id)),
        isNull,
      );

      final switched = await repository.switchTo(bilal.id);
      expect(switched.id, bilal.id);
      expect(switched.name, 'Bilal Ahmed');

      expect(
        () => repository.switchTo(amara.id),
        throwsA(isA<AuthFailure>()),
        reason: 'The oldest account is pruned from this device.',
      );
    },
  );

  test('removing a saved account invalidates its session token', () async {
    final amara = await repository.signUp(
      requestFor('Amara Khan', 'amara@pawspot.pk', '03001234567'),
    );
    final bilal = await repository.signUp(
      requestFor('Bilal Ahmed', 'bilal@pawspot.pk', '03211234567'),
    );

    await repository.removeSavedAccount(amara.id);
    expect(
      await secureStore.read(AuthRepositoryImpl.accountTokenKey(amara.id)),
      isNull,
    );

    expect(() => repository.switchTo(amara.id), throwsA(isA<AuthFailure>()));

    final saved = await repository.savedAccounts(currentUserId: bilal.id);
    expect(saved.length, 1);
    expect(saved.single.user.id, bilal.id);
  });

  test('updating the avatar returns a fresh user', () async {
    final user = await repository.signUp(
      requestFor('Amara Khan', 'amara@pawspot.pk', '03001234567'),
    );
    final updated = await repository.updateAvatar(user.id, 'avatars/amara.jpg');
    expect(updated.avatarPath, 'avatars/amara.jpg');
  });
}

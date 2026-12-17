import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/core/providers/app_providers.dart';
import 'package:pawspot/features/auth/domain/auth_user.dart';
import 'package:pawspot/features/auth/presentation/controllers/auth_session_controller.dart';

import '../../helpers/fake_auth_repository.dart';

final _amara = AuthUser(
  id: 1,
  name: 'Amara Khan',
  email: 'amara@pawspot.pk',
  phone: '03001234567',
  createdAt: DateTime(2026),
);

final _bilal = AuthUser(
  id: 2,
  name: 'Bilal Ahmed',
  email: 'bilal@pawspot.pk',
  phone: '03211234567',
  createdAt: DateTime(2026),
);

void main() {
  test(
    'switching accounts bumps the session epoch and refreshes data',
    () async {
      final repository = FakeAuthRepository(
        users: [_amara, _bilal],
        currentUserId: _amara.id,
      );
      final container = ProviderContainer.test(
        overrides: [
          authRepositoryProvider.overrideWithValue(repository),
          initialAuthUserProvider.overrideWithValue(_amara),
        ],
      );

      var epochBuilds = 0;
      final epochView = Provider<int>((ref) {
        epochBuilds++;
        return ref.watch(sessionEpochProvider);
      });

      expect(container.read(sessionControllerProvider).user?.id, _amara.id);
      expect(container.read(epochView), 0);
      expect(epochBuilds, 1);

      final before = await container.read(savedAccountsProvider.future);
      expect(before.firstWhere((a) => a.isCurrent).user.id, _amara.id);
      final callsBeforeSwitch = repository.savedAccountsCalls;

      await container
          .read(sessionControllerProvider.notifier)
          .switchAccount(_bilal.id);

      expect(container.read(sessionControllerProvider).user?.id, _bilal.id);
      expect(container.read(sessionEpochProvider), 1);
      expect(container.read(epochView), 1);
      expect(epochBuilds, 2);

      final after = await container.read(savedAccountsProvider.future);
      expect(after.firstWhere((a) => a.isCurrent).user.id, _bilal.id);
      expect(repository.savedAccountsCalls, greaterThan(callsBeforeSwitch));
    },
  );

  test('signing out clears the session and resets scoped providers', () async {
    final repository = FakeAuthRepository(
      users: [_amara],
      currentUserId: _amara.id,
    );
    final container = ProviderContainer.test(
      overrides: [
        authRepositoryProvider.overrideWithValue(repository),
        initialAuthUserProvider.overrideWithValue(_amara),
      ],
    );

    expect(container.read(sessionControllerProvider).isAuthenticated, isTrue);
    await container.read(sessionControllerProvider.notifier).signOut();

    expect(container.read(sessionControllerProvider).isAuthenticated, isFalse);
    expect(container.read(sessionEpochProvider), 1);
  });

  test('removing the active account signs the person out', () async {
    final repository = FakeAuthRepository(
      users: [_amara, _bilal],
      currentUserId: _amara.id,
    );
    final container = ProviderContainer.test(
      overrides: [
        authRepositoryProvider.overrideWithValue(repository),
        initialAuthUserProvider.overrideWithValue(_amara),
      ],
    );

    await container
        .read(sessionControllerProvider.notifier)
        .removeSavedAccount(_amara.id);

    expect(container.read(sessionControllerProvider).user, isNull);
    expect(container.read(sessionEpochProvider), 1);
  });
}

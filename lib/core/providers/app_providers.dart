import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/data/auth_repository_impl.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/auth/domain/auth_user.dart';
import '../db/app_database.dart';
import '../db/demo_data_service.dart';
import '../media/media_service.dart';
import '../media/media_service_factory.dart';
import '../security/password_hasher.dart';
import '../storage/secure_store.dart';

/// Overridden in `main` with the opened database.
final appDatabaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('appDatabaseProvider must be overridden'),
);

/// Overridden in tests with [InMemorySecureStore].
final secureStoreProvider = Provider<SecureStore>((ref) => createSecureStore());

/// Overridden in tests with a fast, synchronous hasher.
final passwordHasherProvider = Provider<PasswordHasher>(
  (ref) => const PasswordHasher(),
);

/// Overridden in widget tests with [FakeMediaService]. Native builds use the
/// camera, gallery and compression plugins; web only picks browser files.
final mediaServiceProvider = Provider<MediaService>(
  (ref) => createMediaService(),
);

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    database: ref.watch(appDatabaseProvider),
    hasher: ref.watch(passwordHasherProvider),
    secureStore: ref.watch(secureStoreProvider),
  );
});

final demoDataServiceProvider = Provider<DemoDataService>((ref) {
  return DemoDataService(
    database: ref.watch(appDatabaseProvider),
    hasher: ref.watch(passwordHasherProvider),
  );
});

/// The session restored before the first frame. `AuthSessionController`
/// starts from this value so routing never flickers through a loading screen.
final initialAuthUserProvider = Provider<AuthUser?>((ref) => null);

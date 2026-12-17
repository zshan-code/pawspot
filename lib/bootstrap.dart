import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/db/app_database.dart';
import 'core/db/demo_data_service.dart';
import 'core/media/media_root.dart';
import 'core/security/password_hasher.dart';
import 'core/storage/secure_store.dart';
import 'features/auth/data/auth_repository_impl.dart';
import 'features/auth/domain/auth_user.dart';

/// Everything the widget tree needs, loaded before the first frame.
class AppBootstrap {
  const AppBootstrap({
    required this.database,
    required this.preferences,
    required this.secureStore,
    required this.authRepository,
    required this.demoData,
    required this.initialUser,
  });

  final AppDatabase database;
  final SharedPreferences preferences;
  final SecureStore secureStore;
  final AuthRepositoryImpl authRepository;
  final DemoDataService demoData;
  final AuthUser? initialUser;
}

/// Opens the database, seeds demo accounts once, and restores the saved
/// session from secure storage. No network is touched.
Future<AppBootstrap> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeMediaRoot();

  final preferences = await SharedPreferences.getInstance();
  final database = AppDatabase();
  final secureStore = createSecureStore();
  const hasher = PasswordHasher();
  final demoData = DemoDataService(database: database, hasher: hasher);

  try {
    await demoData.seedIfNeeded();
  } catch (error, stack) {
    // A seeding failure should never stop a returning user from signing in.
    debugPrint('Pawspot: demo seed skipped — $error\n$stack');
  }

  final repository = AuthRepositoryImpl(
    database: database,
    hasher: hasher,
    secureStore: secureStore,
  );

  AuthUser? initialUser;
  try {
    initialUser = await repository.restoreSession();
  } catch (error, stack) {
    debugPrint('Pawspot: session restore skipped — $error\n$stack');
  }

  return AppBootstrap(
    database: database,
    preferences: preferences,
    secureStore: secureStore,
    authRepository: repository,
    demoData: demoData,
    initialUser: initialUser,
  );
}

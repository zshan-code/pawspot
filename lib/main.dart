import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'bootstrap.dart';
import 'core/providers/app_providers.dart';
import 'core/storage/app_preferences.dart';

Future<void> main() async {
  final boot = await bootstrap();

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(boot.database),
        sharedPreferencesProvider.overrideWithValue(boot.preferences),
        secureStoreProvider.overrideWithValue(boot.secureStore),
        authRepositoryProvider.overrideWithValue(boot.authRepository),
        demoDataServiceProvider.overrideWithValue(boot.demoData),
        initialAuthUserProvider.overrideWithValue(boot.initialUser),
      ],
      child: const PawspotApp(),
    ),
  );
}

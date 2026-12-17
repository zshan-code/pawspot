import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'core/routing/app_router.dart';
import 'core/storage/app_preferences.dart';
import 'core/theme/app_spacing.dart';
import 'core/theme/app_theme.dart';

/// Root widget. The router is created once and refreshed when the session or
/// onboarding state changes.
class PawspotApp extends ConsumerWidget {
  const PawspotApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(
      preferencesProvider.select((preferences) => preferences.themeMode),
    );
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      themeAnimationDuration: AppDurations.medium,
      routerConfig: ref.watch(routerProvider),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Immutable app-level preferences (not account data).
@immutable
class AppPreferences {
  const AppPreferences({
    required this.onboardingComplete,
    required this.themeMode,
  });

  final bool onboardingComplete;
  final ThemeMode themeMode;

  AppPreferences copyWith({bool? onboardingComplete, ThemeMode? themeMode}) {
    return AppPreferences(
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppPreferences &&
          other.onboardingComplete == onboardingComplete &&
          other.themeMode == themeMode;

  @override
  int get hashCode => Object.hash(onboardingComplete, themeMode);
}

/// Overridden in `main` with the already-loaded instance.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) =>
      throw UnimplementedError('sharedPreferencesProvider must be overridden'),
);

final preferencesProvider =
    NotifierProvider<PreferencesController, AppPreferences>(
      PreferencesController.new,
    );

/// Owns theme mode and the one-time onboarding flag.
class PreferencesController extends Notifier<AppPreferences> {
  static const _onboardingKey = 'pawspot.onboarding_complete';
  static const _themeKey = 'pawspot.theme_mode';

  SharedPreferences get _prefs => ref.read(sharedPreferencesProvider);

  @override
  AppPreferences build() {
    final prefs = _prefs;
    return AppPreferences(
      onboardingComplete: prefs.getBool(_onboardingKey) ?? false,
      themeMode: _decodeTheme(prefs.getString(_themeKey)),
    );
  }

  void completeOnboarding() {
    state = state.copyWith(onboardingComplete: true);
    _prefs.setBool(_onboardingKey, true);
  }

  void setThemeMode(ThemeMode mode) {
    state = state.copyWith(themeMode: mode);
    _prefs.setString(_themeKey, mode.name);
  }

  ThemeMode _decodeTheme(String? raw) {
    return switch (raw) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }
}

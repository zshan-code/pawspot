import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pawspot/app.dart';
import 'package:pawspot/core/providers/app_providers.dart';
import 'package:pawspot/core/storage/app_preferences.dart';
import 'package:pawspot/core/storage/secure_store.dart';
import 'package:pawspot/features/auth/domain/auth_user.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/fake_auth_repository.dart';

final _amara = AuthUser(
  id: 1,
  name: 'Amara Khan',
  email: 'amara@pawspot.pk',
  phone: '03001234567',
  createdAt: DateTime(2026, 5),
);

final _bilal = AuthUser(
  id: 2,
  name: 'Bilal Ahmed',
  email: 'bilal@pawspot.pk',
  phone: '03211234567',
  createdAt: DateTime(2026, 4),
);

void main() {
  testWidgets('splash, home, profile and account switch land on Chats', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({
      'pawspot.onboarding_complete': true,
      'pawspot.theme_mode': 'light',
    });
    final preferences = await SharedPreferences.getInstance();
    final repository = FakeAuthRepository(
      users: [_amara, _bilal],
      currentUserId: _amara.id,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(preferences),
          authRepositoryProvider.overrideWithValue(repository),
          secureStoreProvider.overrideWithValue(InMemorySecureStore()),
          initialAuthUserProvider.overrideWithValue(_amara),
        ],
        child: const PawspotApp(),
      ),
    );

    // Splash holds for a short brand moment, then routes to Home.
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Hello, Amara.'), findsOneWidget);

    await tester.tap(find.byIcon(LucideIcons.circleUserRound));
    await tester.pumpAndSettle();
    expect(find.text('Amara Khan'), findsOneWidget);

    final switchTile = find.text('Switch account');
    await tester.scrollUntilVisible(switchTile, 200);
    await tester.tap(switchTile);
    await tester.pumpAndSettle();

    expect(find.text('Your accounts'), findsOneWidget);
    await tester.tap(find.text('Bilal Ahmed'));
    await tester.pumpAndSettle();

    expect(find.text('Sending as Bilal Ahmed'), findsOneWidget);
    expect(repository.currentUser?.id, _bilal.id);
  });
}

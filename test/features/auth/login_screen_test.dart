import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pawspot/core/providers/app_providers.dart';
import 'package:pawspot/core/theme/app_theme.dart';
import 'package:pawspot/features/auth/domain/auth_user.dart';
import 'package:pawspot/features/auth/presentation/screens/login_screen.dart';

import '../../helpers/fake_auth_repository.dart';

final _amara = AuthUser(
  id: 1,
  name: 'Amara Khan',
  email: 'amara@pawspot.pk',
  phone: '03001234567',
  createdAt: DateTime(2026),
);

Widget _app(FakeAuthRepository repository) {
  return ProviderScope(
    overrides: [authRepositoryProvider.overrideWithValue(repository)],
    child: MaterialApp(theme: AppTheme.light, home: const LoginScreen()),
  );
}

void main() {
  testWidgets('shows field validation before calling the repository', (
    tester,
  ) async {
    final repository = FakeAuthRepository(users: [_amara]);
    await tester.pumpWidget(_app(repository));

    await tester.ensureVisible(find.byKey(const Key('login-submit')));
    await tester.tap(find.byKey(const Key('login-submit')));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your email.'), findsOneWidget);
    expect(find.text('Please enter your password.'), findsOneWidget);
    expect(repository.signInCalls, 0);
  });

  testWidgets('shows a friendly error for wrong credentials', (tester) async {
    final repository = FakeAuthRepository(users: [_amara]);
    await tester.pumpWidget(_app(repository));

    await tester.enterText(
      find.byKey(const Key('login-email')),
      'amara@pawspot.pk',
    );
    await tester.enterText(
      find.byKey(const Key('login-password')),
      'Worstpass1',
    );
    await tester.ensureVisible(find.byKey(const Key('login-submit')));
    await tester.tap(find.byKey(const Key('login-submit')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('login-error')), findsOneWidget);
    expect(find.text('Email or password is incorrect.'), findsOneWidget);
    expect(repository.signInCalls, 1);
  });

  testWidgets('signs in with valid credentials', (tester) async {
    final repository = FakeAuthRepository(users: [_amara]);
    await tester.pumpWidget(_app(repository));

    await tester.enterText(
      find.byKey(const Key('login-email')),
      'amara@pawspot.pk',
    );
    await tester.enterText(
      find.byKey(const Key('login-password')),
      'Pawspot123',
    );
    await tester.ensureVisible(find.byKey(const Key('login-submit')));
    await tester.tap(find.byKey(const Key('login-submit')));
    await tester.pumpAndSettle();

    expect(repository.signInCalls, 1);
    expect(find.byKey(const Key('login-error')), findsNothing);
  });

  testWidgets('fits a 320dp phone at 1.5x text without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = FakeAuthRepository(users: [_amara]);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [authRepositoryProvider.overrideWithValue(repository)],
        child: MaterialApp(
          theme: AppTheme.light,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.5)),
            child: child!,
          ),
          home: const LoginScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('login-submit')), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
  });
}

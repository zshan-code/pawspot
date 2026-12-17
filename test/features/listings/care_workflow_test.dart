import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pawspot/core/db/app_database.dart';
import 'package:pawspot/core/db/demo_data_service.dart';
import 'package:pawspot/core/providers/app_providers.dart';
import 'package:pawspot/core/security/password_hasher.dart';
import 'package:pawspot/core/theme/app_theme.dart';
import 'package:pawspot/features/auth/domain/auth_user.dart';
import 'package:pawspot/features/listings/domain/listing.dart';
import 'package:pawspot/features/listings/presentation/screens/listing_detail_screen.dart';
import 'package:pawspot/features/listings/presentation/widgets/care_offer_sheet.dart';

import '../../helpers/fake_media_service.dart';

AuthUser _user(User row) {
  return AuthUser(
    id: row.id,
    name: row.name,
    email: row.email,
    phone: row.phone,
    createdAt: row.createdAt,
    avatarPath: row.avatarPath,
  );
}

void _sizePhone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1200, 2600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  late AppDatabase database;
  late int sheruId;
  late AuthUser amara;

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    final service = DemoDataService(
      database: database,
      hasher: const PasswordHasher(iterations: 1000, runInBackground: false),
    );
    await service.seedIfNeeded();
    final amaraRow = (await database.authDao.userByEmail('amara@pawspot.pk'))!;
    amara = _user(amaraRow);
    final sheru =
        await (database.select(database.listings)..where(
              (row) => row.title.equals('Daily walks for Sheru while I travel'),
            ))
            .getSingle();
    sheruId = sheru.id;
  });

  tearDown(() async {
    await database.close();
  });

  Widget wrap(Widget child, {AuthUser? user}) {
    return ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        mediaServiceProvider.overrideWithValue(FakeMediaService()),
        initialAuthUserProvider.overrideWithValue(user ?? amara),
      ],
      child: MaterialApp(theme: AppTheme.light, home: child),
    );
  }

  testWidgets('offer form validates and returns the entered offer', (
    tester,
  ) async {
    _sizePhone(tester);
    CareOfferInput? result;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: FilledButton(
                onPressed: () async {
                  result = await showCareOfferSheet(context);
                },
                child: const Text('Open offer form'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open offer form'));
    await tester.pumpAndSettle();
    expect(find.text('Offer to help'), findsOneWidget);

    await tester.tap(find.byKey(const Key('offer-submit')));
    await tester.pumpAndSettle();
    expect(find.text('Add a short message for the owner.'), findsOneWidget);
    expect(find.text('Add when you are available.'), findsOneWidget);
    expect(result, isNull);

    await tester.enterText(
      find.byKey(const Key('offer-message')),
      'I can walk Sheru every evening this week.',
    );
    await tester.enterText(
      find.byKey(const Key('offer-availability')),
      'Evenings after 6pm',
    );
    await tester.enterText(find.byKey(const Key('offer-price')), '4500');
    await tester.tap(find.text('Experienced'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('offer-submit')));
    await tester.pumpAndSettle();

    expect(result, isNotNull);
    expect(result!.experience, CareExperience.experienced);
    expect(result!.availability, 'Evenings after 6pm');
    expect(result!.proposedPricePkr, 4500);
    expect(result!.message, contains('walk Sheru'));
  });

  testWidgets('owner accepts an offer and the request becomes assigned', (
    tester,
  ) async {
    _sizePhone(tester);

    await tester.pumpWidget(
      wrap(ListingDetailScreen(listingId: sheruId)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Offers'), findsOneWidget);
    expect(find.text('Bilal Ahmed'), findsOneWidget);
    expect(find.text('Sana Malik'), findsOneWidget);
    expect(find.text('Pending'), findsNWidgets(2));

    await tester.tap(find.widgetWithText(FilledButton, 'Accept').first);
    await tester.pumpAndSettle();
    expect(find.text('Accept this offer?'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.widgetWithText(FilledButton, 'Accept'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Assigned'), findsOneWidget);
    expect(find.text('Accepted'), findsOneWidget);
    expect(find.text('Declined'), findsOneWidget);
    expect(find.text('Mark completed'), findsOneWidget);
    expect(find.textContaining('Emergency contact · 03001234567'), findsOneWidget);
  });
}

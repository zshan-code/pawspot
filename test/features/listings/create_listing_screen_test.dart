import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pawspot/core/db/app_database.dart';
import 'package:pawspot/core/media/media_service.dart';
import 'package:pawspot/core/providers/app_providers.dart';
import 'package:pawspot/core/theme/app_theme.dart';
import 'package:pawspot/features/auth/domain/auth_user.dart';
import 'package:pawspot/features/listings/domain/listing.dart';
import 'package:pawspot/features/listings/presentation/screens/create_listing_screen.dart';

import '../../helpers/fake_media_service.dart';

final _amara = AuthUser(
  id: 1,
  name: 'Amara Khan',
  email: 'amara@pawspot.pk',
  phone: '03001234567',
  createdAt: DateTime(2026),
);

const _photo = 'media/photos/pet-1.jpg';
const _video = StoredVideo(
  path: 'media/videos/clip.mp4',
  thumbnailPath: 'media/videos/clip.jpg',
  duration: Duration(seconds: 8),
  sizeBytes: 1200000,
);

Widget _app(
  AppDatabase database, {
  FakeMediaService? media,
  ListingKind kind = ListingKind.sell,
}) {
  return ProviderScope(
    overrides: [
      appDatabaseProvider.overrideWithValue(database),
      initialAuthUserProvider.overrideWithValue(_amara),
      mediaServiceProvider.overrideWithValue(
        media ?? FakeMediaService(photos: const [_photo], video: _video),
      ),
    ],
    child: MaterialApp(
      theme: AppTheme.light,
      home: CreateListingScreen(kind: kind),
    ),
  );
}

void _sizePhone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1200, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _fillDetails(WidgetTester tester) async {
  await tester.enterText(
    find.byKey(const Key('listing-title')),
    'A calm indie puppy',
  );
  await tester.enterText(find.byKey(const Key('listing-species')), 'Dog');
  await tester.enterText(find.byKey(const Key('listing-city')), 'Lahore');
  await tester.enterText(
    find.byKey(const Key('listing-description')),
    'Friendly with children and already house trained.',
  );
  await tester.enterText(find.byKey(const Key('listing-price')), '30000');
}

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() async {
    await database.close();
  });

  testWidgets('blocks an empty details step with field messages', (
    tester,
  ) async {
    _sizePhone(tester);

    await tester.pumpWidget(_app(database));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('listing-continue')));
    await tester.pumpAndSettle();

    expect(find.text('Give the listing a title.'), findsOneWidget);
    expect(find.text('Which animal is this?'), findsOneWidget);
    expect(find.text('Where is the animal?'), findsOneWidget);
    expect(find.text('Tell people a little about the animal.'), findsOneWidget);
    expect(find.text('Add a price in PKR.'), findsOneWidget);
    expect(find.text('One last look'), findsNothing);
  });

  testWidgets('picks photos and a video, then reaches review', (tester) async {
    _sizePhone(tester);
    final media = FakeMediaService(photos: const [_photo], video: _video);

    await tester.pumpWidget(_app(database, media: media));
    await tester.pumpAndSettle();

    await _fillDetails(tester);
    await tester.tap(find.byKey(const Key('listing-continue')));
    await tester.pumpAndSettle();

    expect(find.text('Add 1–5 real photos'), findsOneWidget);
    await tester.tap(find.byKey(const Key('photo-gallery')));
    await tester.pumpAndSettle();
    expect(find.text('Cover photo'), findsOneWidget);
    expect(find.text('1 of 5 photos'), findsOneWidget);
    expect(media.photoPicks, 1);

    await tester.tap(find.byKey(const Key('listing-continue')));
    await tester.pumpAndSettle();
    expect(find.text('A short clip, if you like'), findsOneWidget);

    await tester.tap(find.byKey(const Key('video-gallery')));
    await tester.pumpAndSettle();
    expect(find.text('Clip added'), findsOneWidget);
    expect(find.textContaining('0:08'), findsWidgets);
    expect(media.videoPicks, 1);

    await tester.tap(find.byKey(const Key('listing-continue')));
    await tester.pumpAndSettle();
    expect(find.text('One last look'), findsOneWidget);
    expect(find.text('A calm indie puppy'), findsWidgets);
    expect(find.text('1 selected'), findsOneWidget);
    expect(find.text('0:08 · 1.1 MB'), findsOneWidget);
  });

  testWidgets('requires at least one photo before the video step', (
    tester,
  ) async {
    _sizePhone(tester);

    await tester.pumpWidget(
      _app(database, media: FakeMediaService(photos: const [])),
    );
    await tester.pumpAndSettle();

    await _fillDetails(tester);
    await tester.tap(find.byKey(const Key('listing-continue')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('listing-continue')));
    await tester.pumpAndSettle();

    expect(find.text('Add at least one photo.'), findsOneWidget);
    expect(find.text('A short clip, if you like'), findsNothing);
  });

  testWidgets('care requests require a date range', (tester) async {
    _sizePhone(tester);

    await tester.pumpWidget(_app(database, kind: ListingKind.care));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('listing-title')),
      'Evening feeds for Noor',
    );
    await tester.enterText(find.byKey(const Key('listing-species')), 'Cat');
    await tester.enterText(find.byKey(const Key('listing-city')), 'Lahore');
    await tester.enterText(
      find.byKey(const Key('listing-description')),
      'Noor needs a wet pouch and fresh water each evening.',
    );

    await tester.tap(find.byKey(const Key('listing-continue')));
    await tester.pumpAndSettle();

    expect(find.text('Choose the days you need care.'), findsOneWidget);
    expect(find.text('A short clip, if you like'), findsNothing);
  });
}

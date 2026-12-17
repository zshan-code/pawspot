import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/core/db/app_database.dart';
import 'package:pawspot/core/db/demo_data_service.dart';
import 'package:pawspot/core/security/password_hasher.dart';

void main() {
  late AppDatabase database;
  late DemoDataService service;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    service = DemoDataService(
      database: database,
      hasher: const PasswordHasher(iterations: 1000, runInBackground: false),
    );
  });

  tearDown(() async {
    await database.close();
  });

  test('seeds four demo users only once', () async {
    await service.seedIfNeeded();
    expect(await database.authDao.userCount(), 4);

    await service.seedIfNeeded();
    expect(await database.authDao.userCount(), 4);

    final users = await database.authDao.allUsers();
    expect(users.map((user) => user.email), contains('amara@pawspot.pk'));
    expect(
      users.every((user) => user.passwordHash != DemoDataService.demoPassword),
      isTrue,
    );
  });

  test('seeds one bundled demo video', () async {
    await service.seedIfNeeded();

    final videos = await database.select(database.listingVideos).get();
    expect(videos, hasLength(1));
    expect(videos.single.path, 'assets/demo/sample-video-rabbit.mp4');
    expect(videos.single.thumbnailPath, isNotEmpty);
    expect(videos.single.durationMs, greaterThan(0));
    expect(videos.single.sizeBytes, greaterThan(0));
  });

  test('adds the demo video to an existing Milestone 2 install', () async {
    await service.seedIfNeeded();
    await database.delete(database.listingVideos).go();
    expect(await database.select(database.listingVideos).get(), isEmpty);

    await service.seedIfNeeded();

    final videos = await database.select(database.listingVideos).get();
    expect(videos, hasLength(1));
    expect(videos.single.path, 'assets/demo/sample-video-rabbit.mp4');
  });

  test('reset wipes local data and restores demo accounts', () async {
    await service.seedIfNeeded();

    await service.resetDemoData();

    expect(await database.authDao.userCount(), 4);
    final restored = await database.authDao.userByEmail('amara@pawspot.pk');
    expect(restored, isNotNull);
    expect(DemoDataService.demoPeople, hasLength(4));
  });
}

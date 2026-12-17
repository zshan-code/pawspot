import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/core/db/app_database.dart';
import 'package:pawspot/core/db/demo_data_service.dart';
import 'package:pawspot/core/security/password_hasher.dart';
import 'package:pawspot/features/listings/data/listings_repository_impl.dart';
import 'package:pawspot/features/listings/domain/listing.dart';
import 'package:pawspot/features/listings/domain/listings_repository.dart';

import '../../helpers/fake_media_service.dart';

const _clip = ListingVideo(
  path: 'media/videos/clip.mp4',
  thumbnailPath: 'media/videos/clip.jpg',
  duration: Duration(seconds: 10),
  sizeBytes: 600000,
);

ListingInput _input({required List<String> photos, ListingVideo? video}) {
  return ListingInput(
    kind: ListingKind.sell,
    title: 'A calm indie puppy',
    species: 'Dog',
    breed: 'Indie',
    ageMonths: 4,
    gender: ListingGender.female,
    city: 'Lahore',
    description: 'Friendly with children and already house trained.',
    pricePkr: 30000,
    careFrom: null,
    careTo: null,
    careRoutine: null,
    paymentOfferedPkr: null,
    isFree: false,
    photoPaths: photos,
    video: video,
  );
}

void main() {
  late AppDatabase database;
  late ListingsRepositoryImpl repository;
  late FakeMediaService media;
  late int amaraId;

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    final service = DemoDataService(
      database: database,
      hasher: const PasswordHasher(iterations: 1000, runInBackground: false),
    );
    await service.seedIfNeeded();
    media = FakeMediaService();
    repository = ListingsRepositoryImpl(database: database, media: media);
    amaraId = (await database.authDao.userByEmail('amara@pawspot.pk'))!.id;
  });

  tearDown(() async {
    await database.close();
  });

  test('seeds sell listings and open care requests', () async {
    final home = await repository.browse(filter: const ListingFilter());
    expect(home.items, hasLength(7));
    expect(home.hasMore, isFalse);

    final sell = await repository.browse(
      filter: const ListingFilter(),
      kind: ListingKind.sell,
    );
    final care = await repository.browse(
      filter: const ListingFilter(),
      kind: ListingKind.care,
    );
    expect(sell.items, hasLength(6));
    // Assigned, completed and expired demo requests stay out of the feed.
    expect(care.items, hasLength(1));
    expect(care.items.single.isCareOpen, isTrue);
    expect(
      sell.items.every((listing) => listing.kind == ListingKind.sell),
      isTrue,
    );
    expect(
      care.items.every((listing) => listing.kind == ListingKind.care),
      isTrue,
    );
  });

  test('search matches title, breed and city', () async {
    final persian = await repository.browse(
      filter: const ListingFilter(search: 'persian'),
    );
    expect(persian.items, hasLength(1));
    expect(persian.items.single.breed, 'Persian');

    final lahore = await repository.browse(
      filter: const ListingFilter(search: 'Lahore'),
    );
    expect(lahore.items, isNotEmpty);
    expect(lahore.items.every((listing) => listing.city == 'Lahore'), isTrue);
  });

  test('filters by species, city, price and age', () async {
    final cats = await repository.browse(
      filter: const ListingFilter(species: 'Cat'),
    );
    expect(cats.items, isNotEmpty);
    expect(cats.items.every((listing) => listing.species == 'Cat'), isTrue);

    final islamabad = await repository.browse(
      filter: const ListingFilter(city: 'Islamabad'),
    );
    expect(
      islamabad.items.every((listing) => listing.city == 'Islamabad'),
      isTrue,
    );

    final midRange = await repository.browse(
      filter: const ListingFilter(minPricePkr: 20000, maxPricePkr: 90000),
    );
    expect(midRange.items, isNotEmpty);
    expect(
      midRange.items.every(
        (listing) =>
            (listing.effectivePricePkr ?? 0) >= 20000 &&
            (listing.effectivePricePkr ?? 0) <= 90000,
      ),
      isTrue,
    );

    final babies = await repository.browse(
      filter: const ListingFilter(age: ListingAgeBand.baby),
    );
    expect(babies.items, isNotEmpty);
    expect(
      babies.items.every((listing) => (listing.ageMonths ?? 0) <= 11),
      isTrue,
    );
  });

  test('paginates without repeats', () async {
    final first = await repository.browse(
      filter: const ListingFilter(),
      limit: 4,
    );
    expect(first.items, hasLength(4));
    expect(first.hasMore, isTrue);

    final second = await repository.browse(
      filter: const ListingFilter(),
      limit: 4,
      offset: first.items.length,
    );
    expect(second.items, hasLength(3));
    final ids = {...first.items.map((listing) => listing.id)};
    expect(second.items.any((listing) => ids.contains(listing.id)), isFalse);
  });

  test('sorts by newest and price', () async {
    final priceLow = await repository.browse(
      filter: const ListingFilter(sort: ListingSort.priceLow),
      kind: ListingKind.sell,
    );
    final prices = priceLow.items
        .map((listing) => listing.pricePkr ?? 0)
        .toList();
    final sorted = [...prices]..sort();
    expect(prices, sorted);
  });

  test('creates, updates and deletes an owned listing', () async {
    final input = ListingInput(
      kind: ListingKind.sell,
      title: 'A calm indie puppy',
      species: 'Dog',
      breed: 'Indie',
      ageMonths: 4,
      gender: ListingGender.female,
      city: 'Lahore',
      description: 'Friendly with children and already house trained.',
      pricePkr: 30000,
      careFrom: null,
      careTo: null,
      careRoutine: null,
      paymentOfferedPkr: null,
      isFree: false,
      photoPaths: const ['assets/demo/07-indie-dog.jpg'],
    );

    final created = await repository.create(ownerId: amaraId, input: input);
    expect(created.title, input.title);
    expect(created.ownerName, 'Amara Khan');
    expect(created.photoPaths, hasLength(1));

    final updated = await repository.update(
      ownerId: amaraId,
      listingId: created.id,
      input: ListingInput(
        kind: input.kind,
        title: 'A very calm indie puppy',
        species: input.species,
        breed: input.breed,
        ageMonths: input.ageMonths,
        gender: input.gender,
        city: input.city,
        description: input.description,
        pricePkr: 28000,
        careFrom: null,
        careTo: null,
        careRoutine: null,
        paymentOfferedPkr: null,
        isFree: false,
        photoPaths: input.photoPaths,
      ),
    );
    expect(updated.title, 'A very calm indie puppy');
    expect(updated.pricePkr, 28000);

    await repository.delete(ownerId: amaraId, listingId: created.id);
    expect(await repository.findById(created.id), isNull);
  });

  test('persists one video and returns it in the feed and detail', () async {
    final created = await repository.create(
      ownerId: amaraId,
      input: _input(photos: const ['media/photos/pet.jpg'], video: _clip),
    );

    expect(created.video?.path, _clip.path);
    expect(created.video?.durationLabel, '0:10');

    final detail = await repository.findById(created.id);
    expect(detail?.video?.thumbnailPath, _clip.thumbnailPath);
    expect(detail?.video?.sizeBytes, _clip.sizeBytes);

    final feed = await repository.browse(filter: const ListingFilter());
    expect(
      feed.items.firstWhere((listing) => listing.id == created.id).hasVideo,
      isTrue,
    );
  });

  test(
    'deletes removed photo and video files, then all media on delete',
    () async {
      final created = await repository.create(
        ownerId: amaraId,
        input: _input(photos: const ['media/photos/old.jpg'], video: _clip),
      );

      await repository.update(
        ownerId: amaraId,
        listingId: created.id,
        input: _input(photos: const ['media/photos/new.jpg']),
      );

      expect(media.deleted, contains('media/photos/old.jpg'));
      expect(media.deleted, contains(_clip.path));
      expect(media.deleted, contains(_clip.thumbnailPath));
      expect(media.deleted, isNot(contains('media/photos/new.jpg')));

      media.deleted.clear();
      await repository.delete(ownerId: amaraId, listingId: created.id);
      expect(media.deleted, contains('media/photos/new.jpg'));
    },
  );

  test('rejects invalid input and foreign edits', () async {
    final invalid = ListingInput(
      kind: ListingKind.sell,
      title: 'Hi',
      species: 'Dog',
      breed: '',
      ageMonths: null,
      gender: ListingGender.unknown,
      city: 'Lahore',
      description: 'short',
      pricePkr: null,
      careFrom: null,
      careTo: null,
      careRoutine: null,
      paymentOfferedPkr: null,
      isFree: false,
      photoPaths: const [],
    );
    await expectLater(
      repository.create(ownerId: amaraId, input: invalid),
      throwsA(isA<ListingFailure>()),
    );

    final other = await database.authDao.userByEmail('bilal@pawspot.pk');
    final bilalListing = (await repository.myListings(other!.id)).first;
    await expectLater(
      repository.update(
        ownerId: amaraId,
        listingId: bilalListing.id,
        input: invalid,
      ),
      throwsA(isA<ListingFailure>()),
    );
  });

  test('toggles favourites for the active account', () async {
    final listing = (await repository.browse(filter: const ListingFilter()))
        .items
        .first;

    expect(await repository.favoriteIds(amaraId), isEmpty);
    expect(
      await repository.toggleFavorite(userId: amaraId, listingId: listing.id),
      isTrue,
    );
    expect(await repository.favoriteIds(amaraId), contains(listing.id));
    final saved = await repository.favorites(amaraId);
    expect(saved.map((item) => item.id), contains(listing.id));

    expect(
      await repository.toggleFavorite(userId: amaraId, listingId: listing.id),
      isFalse,
    );
    expect(await repository.favoriteIds(amaraId), isEmpty);
  });

  test('offers species and cities taken from real listings', () async {
    final options = await repository.filterOptions();
    expect(options.species, containsAll(['Dog', 'Cat', 'Rabbit', 'Bird']));
    expect(options.cities, containsAll(['Lahore', 'Karachi', 'Islamabad']));
  });

  ListingInput careInput({
    required DateTime from,
    required DateTime to,
    bool isFree = false,
    int? payment = 5000,
  }) {
    return ListingInput(
      kind: ListingKind.care,
      title: 'Weekend care for a quiet cat',
      species: 'Cat',
      breed: 'Tabby',
      ageMonths: 24,
      gender: ListingGender.female,
      city: 'Lahore',
      description: 'Needs one evening feed and a little company.',
      pricePkr: null,
      careFrom: from,
      careTo: to,
      careRoutine: 'One pouch at 6pm, fresh water and a quick play.',
      medicationNotes: 'No medicine.',
      behaviourNotes: 'Shy at first, warms up quickly.',
      paymentOfferedPkr: payment,
      isFree: isFree,
      photoPaths: const ['media/photos/cat.jpg'],
    );
  }

  Future<Listing> openCareRequest() async {
    final care = await repository.browse(
      filter: const ListingFilter(),
      kind: ListingKind.care,
    );
    return care.items.single;
  }

  test('seeds offers and accepting one assigns the request', () async {
    final listing = await openCareRequest();
    expect(listing.offerCount, 0);
    expect(listing.isCareOpen, isTrue);

    final offers = await repository.offersFor(
      listingId: listing.id,
      viewerId: amaraId,
    );
    expect(offers, hasLength(2));
    expect(offers.every((offer) => offer.isPending), isTrue);

    final bilalOffer = offers.firstWhere(
      (offer) => offer.caretakerName == 'Bilal Ahmed',
    );
    await repository.acceptOffer(ownerId: amaraId, offerId: bilalOffer.id);

    final assigned = await repository.findById(listing.id);
    expect(assigned?.careStatus, CareStatus.assigned);
    expect(assigned?.visibleInFeed, isFalse);

    final after = await repository.offersFor(
      listingId: listing.id,
      viewerId: amaraId,
    );
    final accepted = after.where((offer) => offer.isAccepted).toList();
    final declined = after.where(
      (offer) => offer.status == CareOfferStatus.declined,
    );
    expect(accepted, hasLength(1));
    expect(accepted.single.caretakerName, 'Bilal Ahmed');
    expect(declined, hasLength(1));

    // The caretaker sees the accepted offer and the owner's phone.
    final bilal = await database.authDao.userByEmail('bilal@pawspot.pk');
    final mine = await repository.myOffers(bilal!.id);
    final acceptedMine = mine.firstWhere(
      (item) => item.offer.listingId == listing.id,
    );
    expect(acceptedMine.offer.isAccepted, isTrue);
    expect(acceptedMine.listing.ownerPhone, isNotEmpty);
  });

  test('rejects duplicate and self offers', () async {
    final listing = await openCareRequest();
    final bilal = await database.authDao.userByEmail('bilal@pawspot.pk');
    const input = CareOfferInput(
      message: 'I can help with the evening walk every day.',
      experience: CareExperience.some,
      availability: 'Evenings',
    );

    await expectLater(
      repository.submitOffer(
        listingId: listing.id,
        caretakerId: bilal!.id,
        input: input,
      ),
      throwsA(isA<ListingFailure>()),
    );
    await expectLater(
      repository.submitOffer(
        listingId: listing.id,
        caretakerId: amaraId,
        input: input,
      ),
      throwsA(isA<ListingFailure>()),
    );
  });

  test('care lifecycle only moves forward and marks sold hides a sale',
      () async {
    final created = await repository.create(
      ownerId: amaraId,
      input: careInput(
        from: DateTime.now().add(const Duration(days: 3)),
        to: DateTime.now().add(const Duration(days: 8)),
      ),
    );
    expect(created.careStatus, CareStatus.open);
    expect(created.visibleInFeed, isTrue);

    await expectLater(
      repository.setCareStatus(
        ownerId: amaraId,
        listingId: created.id,
        status: CareStatus.completed,
      ),
      throwsA(isA<ListingFailure>()),
    );

    final assigned = await repository.setCareStatus(
      ownerId: amaraId,
      listingId: created.id,
      status: CareStatus.assigned,
    );
    expect(assigned.careStatus, CareStatus.assigned);
    final completed = await repository.setCareStatus(
      ownerId: amaraId,
      listingId: created.id,
      status: CareStatus.completed,
    );
    expect(completed.careStatus, CareStatus.completed);

    final sale = await repository.create(
      ownerId: amaraId,
      input: _input(photos: const ['media/photos/puppy.jpg']),
    );
    final sold = await repository.markSold(
      ownerId: amaraId,
      listingId: sale.id,
    );
    expect(sold.isSold, isTrue);
    final feed = await repository.browse(
      filter: const ListingFilter(),
      kind: ListingKind.sell,
    );
    expect(feed.items.any((item) => item.id == sale.id), isFalse);
    final mine = await repository.myListings(amaraId);
    expect(mine.firstWhere((item) => item.id == sale.id).isSold, isTrue);
  });

  test('expired requests leave the feed and offer counts stay pending',
      () async {
    final expired = await repository.create(
      ownerId: amaraId,
      input: careInput(
        from: DateTime.now().subtract(const Duration(days: 5)),
        to: DateTime.now().subtract(const Duration(days: 2)),
      ),
    );
    final detail = await repository.findById(expired.id);
    expect(detail?.careStatus, CareStatus.expired);
    expect(detail?.visibleInFeed, isFalse);

    final mine = await repository.myCareRequests(amaraId);
    final sheru = mine.firstWhere(
      (item) => item.title == 'Daily walks for Sheru while I travel',
    );
    expect(sheru.offerCount, 2);
  });

  test('care filters use date overlap, payment and max budget', () async {
    final listing = await openCareRequest();
    final from = listing.careFrom!;
    final to = listing.careTo!;

    final overlapping = await repository.browse(
      filter: ListingFilter(
        careStart: from.add(const Duration(days: 1)),
        careEnd: to.subtract(const Duration(days: 1)),
      ),
      kind: ListingKind.care,
    );
    expect(overlapping.items.map((item) => item.id), contains(listing.id));

    final outside = await repository.browse(
      filter: ListingFilter(
        careStart: to.add(const Duration(days: 30)),
        careEnd: to.add(const Duration(days: 40)),
      ),
      kind: ListingKind.care,
    );
    expect(outside.items, isEmpty);

    final paid = await repository.browse(
      filter: const ListingFilter(carePayment: CarePaymentFilter.paid),
      kind: ListingKind.care,
    );
    expect(paid.items.map((item) => item.id), contains(listing.id));
    final free = await repository.browse(
      filter: const ListingFilter(carePayment: CarePaymentFilter.free),
      kind: ListingKind.care,
    );
    expect(free.items, isEmpty);

    final withinBudget = await repository.browse(
      filter: const ListingFilter(maxPricePkr: 7000),
      kind: ListingKind.care,
    );
    expect(withinBudget.items.map((item) => item.id), contains(listing.id));
    final tooTight = await repository.browse(
      filter: const ListingFilter(maxPricePkr: 5000),
      kind: ListingKind.care,
    );
    expect(tooTight.items, isEmpty);
  });
}

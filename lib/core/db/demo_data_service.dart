import 'package:drift/drift.dart';

import '../../features/auth/data/daos/auth_dao.dart';
import '../../features/listings/domain/listing.dart';
import '../security/password_hasher.dart';
import 'app_database.dart';

/// A demo person shown on the login screen and seeded on first launch.
class DemoPerson {
  const DemoPerson({
    required this.name,
    required this.email,
    required this.phone,
  });

  final String name;
  final String email;
  final String phone;
}

/// Seeds calm, realistic demo data so the app is never empty on first launch.
/// Listings reuse the bundled sample images, so a fresh install works offline.
class DemoDataService {
  DemoDataService({required AppDatabase database, required this.hasher})
    : _db = database,
      _dao = database.authDao;

  final AppDatabase _db;
  final AuthDao _dao;
  final PasswordHasher hasher;

  static const String demoPassword = 'Pawspot123';

  static bool isDemoEmail(String email) {
    final clean = email.trim().toLowerCase();
    return demoPeople.any((person) => person.email.toLowerCase() == clean);
  }

  static const List<DemoPerson> demoPeople = [
    DemoPerson(
      name: 'Amara Khan',
      email: 'amara@pawspot.pk',
      phone: '03001234567',
    ),
    DemoPerson(
      name: 'Bilal Ahmed',
      email: 'bilal@pawspot.pk',
      phone: '03211234567',
    ),
    DemoPerson(
      name: 'Sana Malik',
      email: 'sana@pawspot.pk',
      phone: '03331234567',
    ),
    DemoPerson(
      name: 'Usman Raza',
      email: 'usman@pawspot.pk',
      phone: '03451234567',
    ),
  ];

  /// Creates the demo accounts and listings only when they are missing. An
  /// install from the first milestone keeps its accounts and gets listings on
  /// the next launch. An install from Milestone 2 gets the demo clip added to
  /// its existing rabbit listing instead of being wiped.
  Future<void> seedIfNeeded() async {
    if (await _dao.userCount() == 0) {
      await _seedDemoUsers();
    }
    if ((await _db.select(_db.listings).get()).isNotEmpty) {
      await _backfillDemoVideo();
      await _backfillCareDetails();
    } else {
      await _seedDemoListings();
    }
    await _seedDemoOffers();
    await _seedDemoChats();
  }

  /// Adds medication and behaviour notes to care requests seeded by earlier
  /// milestones without touching anything the owner may have edited.
  Future<void> _backfillCareDetails() async {
    final rows = await (_db.select(
      _db.listings,
    )..where((row) => row.kind.equals(ListingKind.care.dbValue))).get();
    for (final row in rows) {
      final medication = _demoMedication[row.title];
      final behaviour = _demoBehaviour[row.title];
      if (medication == null && behaviour == null) continue;
      await (_db.update(_db.listings)..where((l) => l.id.equals(row.id))).write(
        ListingsCompanion(
          medicationNotes: medication != null && row.medicationNotes == null
              ? Value(medication)
              : const Value.absent(),
          behaviourNotes: behaviour != null && row.behaviourNotes == null
              ? Value(behaviour)
              : const Value.absent(),
        ),
      );
    }
  }

  static const Map<String, String> _demoMedication = {
    'Evening feeding for two bunnies':
        'No medicine. One bunny is mildly arthritic, so keep her ramp low.',
    'Evening feeding for a grey cat': 'No medication. Hairball paste weekly.',
    'Company for a senior beagle':
        'Half tablet with lunch, kept in the kitchen cupboard.',
    'Daily walks for Sheru while I travel': 'No medication.',
  };

  static const Map<String, String> _demoBehaviour = {
    'Evening feeding for two bunnies':
        'Curious and gentle. Let them sniff your hand before picking up.',
    'Evening feeding for a grey cat':
        'Shy at first, settles once you sit quietly nearby.',
    'Company for a senior beagle':
        'Deaf in one ear, so approach from the front. Very gentle.',
    'Daily walks for Sheru while I travel':
        'Friendly with people and other dogs. Pulls a little at the start.',
  };

  /// Seeds a handful of offers so the owner and caretaker views are never
  /// empty. Runs on fresh installs and on installs from earlier milestones.
  Future<void> _seedDemoOffers() async {
    if ((await _db.select(_db.careOffers).get()).isNotEmpty) return;

    final users = <String, int>{};
    for (final person in demoPeople) {
      final user = await _dao.userByEmail(person.email);
      if (user != null) users[person.email] = user.id;
    }
    final amara = users['amara@pawspot.pk'];
    final bilal = users['bilal@pawspot.pk'];
    final sana = users['sana@pawspot.pk'];
    final usman = users['usman@pawspot.pk'];
    if (amara == null || bilal == null || sana == null || usman == null) {
      return;
    }

    Future<int?> listingId(String title) async {
      final row = await (_db.select(
        _db.listings,
      )..where((listing) => listing.title.equals(title))).getSingleOrNull();
      return row?.id;
    }

    final sheru = await listingId('Daily walks for Sheru while I travel');
    final bunnies = await listingId('Evening feeding for two bunnies');
    final greyCat = await listingId('Evening feeding for a grey cat');
    final now = DateTime.now();

    final offers = <CareOffersCompanion>[];
    if (sheru != null) {
      offers.addAll([
        CareOffersCompanion.insert(
          listingId: sheru,
          caretakerId: bilal,
          message:
              'I walk my own two dogs every morning and would be glad to help '
              'Sheru. I know the neighbourhood well.',
          experience: CareExperience.experienced.dbValue,
          availability: 'Mornings before 9am and evenings after 6pm',
          proposedPricePkr: const Value(5000),
          status: const Value('pending'),
          createdAt: now.subtract(const Duration(hours: 6)),
          updatedAt: now.subtract(const Duration(hours: 6)),
        ),
        CareOffersCompanion.insert(
          listingId: sheru,
          caretakerId: sana,
          message:
              'I live two streets away and can take him on both walks while '
              'you are away. Happy to meet him first.',
          experience: CareExperience.some.dbValue,
          availability: 'Every day, flexible timings',
          proposedPricePkr: const Value(6000),
          status: const Value('pending'),
          createdAt: now.subtract(const Duration(hours: 3)),
          updatedAt: now.subtract(const Duration(hours: 3)),
        ),
      ]);
    }
    if (bunnies != null) {
      // The bunnies request is assigned to Sana in the demo timeline.
      await (_db.update(_db.listings)..where((l) => l.id.equals(bunnies)))
          .write(const ListingsCompanion(status: Value('assigned')));
      offers.addAll([
        CareOffersCompanion.insert(
          listingId: bunnies,
          caretakerId: sana,
          message:
              'Rabbits are my favourite. I can drop by after work, top up hay '
              'and spend a little time with them.',
          experience: CareExperience.experienced.dbValue,
          availability: 'Weekdays after 5pm',
          status: const Value('accepted'),
          createdAt: now.subtract(const Duration(days: 1, hours: 4)),
          updatedAt: now.subtract(const Duration(days: 1)),
        ),
        CareOffersCompanion.insert(
          listingId: bunnies,
          caretakerId: usman,
          message:
              'I can help in the mornings if the evening slot is still open. '
              'I have looked after rabbits before.',
          experience: CareExperience.some.dbValue,
          availability: 'Mornings only',
          status: const Value('declined'),
          createdAt: now.subtract(const Duration(days: 1, hours: 2)),
          updatedAt: now.subtract(const Duration(days: 1)),
        ),
      ]);
    }
    if (greyCat != null) {
      await (_db.update(_db.listings)..where((l) => l.id.equals(greyCat)))
          .write(const ListingsCompanion(status: Value('completed')));
      offers.add(
        CareOffersCompanion.insert(
          listingId: greyCat,
          caretakerId: amara,
          message:
              'I am nearby and used to shy cats. I can feed Noor and scoop the '
              'litter each evening.',
          experience: CareExperience.experienced.dbValue,
          availability: 'Evenings, all week',
          status: const Value('accepted'),
          createdAt: now.subtract(const Duration(days: 9)),
          updatedAt: now.subtract(const Duration(days: 8)),
        ),
      );
    }

    for (final offer in offers) {
      await _db.into(_db.careOffers).insert(offer);
    }
  }

  Future<void> _backfillDemoVideo() async {
    final rabbit =
        await (_db.select(_db.listings)..where(
              (row) => row.title.equals('Holland lop rabbit, very calm'),
            ))
            .getSingleOrNull();
    if (rabbit == null) return;
    final existing = await (_db.select(
      _db.listingVideos,
    )..where((row) => row.listingId.equals(rabbit.id))).getSingleOrNull();
    if (existing != null) return;
    await _db
        .into(_db.listingVideos)
        .insert(
          ListingVideosCompanion.insert(
            listingId: rabbit.id,
            path: 'assets/demo/sample-video-rabbit.mp4',
            thumbnailPath: 'assets/demo/03-holland-lop.jpg',
            durationMs: 10027,
            sizeBytes: 788493,
          ),
        );
  }

  /// Seeds three calm demo threads across users so the Chats tab is never
  /// empty on a fresh install or on an install from Milestones 1-4.
  Future<void> _seedDemoChats() async {
    final users = <String, int>{};
    for (final person in demoPeople) {
      final user = await _dao.userByEmail(person.email);
      if (user != null) users[person.email] = user.id;
    }
    final amara = users['amara@pawspot.pk'];
    final bilal = users['bilal@pawspot.pk'];
    final sana = users['sana@pawspot.pk'];
    final usman = users['usman@pawspot.pk'];
    if (amara == null || bilal == null || sana == null || usman == null) {
      return;
    }

    Future<int?> listingId(String title) async {
      final row = await (_db.select(
        _db.listings,
      )..where((listing) => listing.title.equals(title))).getSingleOrNull();
      return row?.id;
    }

    final kitten = await listingId('Playful tabby kitten, litter trained');
    final biscuit = await listingId('Biscuit, a gentle golden retriever pup');
    final persian = await listingId('Persian kitten, litter trained');
    final now = DateTime.now();

    if (kitten != null) {
      await _insertDemoChat(
        listingId: kitten,
        buyerId: amara,
        sellerId: sana,
        buyerUnread: 1,
        sellerUnread: 0,
        messages: [
          _DemoMessage(
            senderId: amara,
            body: 'Hi Sana, is the tabby kitten still available?',
            sentAt: now.subtract(const Duration(days: 2, hours: 3)),
          ),
          _DemoMessage(
            senderId: sana,
            body:
                'Hello! Yes, he is still with me. He is litter trained and '
                'used to a quiet flat.',
            sentAt: now.subtract(const Duration(days: 2, hours: 2)),
          ),
          _DemoMessage(
            senderId: amara,
            body: 'That sounds perfect. Could I visit this weekend?',
            sentAt: now.subtract(const Duration(days: 1, hours: 5)),
          ),
          _DemoMessage(
            senderId: sana,
            body:
                'Saturday afternoon works well. I am in Islamabad, near F-7. '
                'Let me know what time suits you.',
            sentAt: now.subtract(const Duration(days: 1, hours: 4)),
          ),
        ],
      );
    }

    if (biscuit != null) {
      await _insertDemoChat(
        listingId: biscuit,
        buyerId: bilal,
        sellerId: amara,
        buyerUnread: 1,
        sellerUnread: 0,
        messages: [
          _DemoMessage(
            senderId: bilal,
            body: 'Assalam o alaikum, is Biscuit good with young children?',
            sentAt: now.subtract(const Duration(days: 1, hours: 9)),
          ),
          _DemoMessage(
            senderId: amara,
            body:
                'He is very gentle and has grown up around children. He is '
                'also sleeping through the night now.',
            sentAt: now.subtract(const Duration(days: 1, hours: 8)),
          ),
          _DemoMessage(
            senderId: bilal,
            body: 'Thank you. What is the best time to meet him?',
            sentAt: now.subtract(const Duration(hours: 6)),
          ),
          _DemoMessage(
            senderId: amara,
            body:
                'Evenings after 5pm are easiest. You can come by any day this '
                'week, just message me first.',
            sentAt: now.subtract(const Duration(hours: 5)),
          ),
        ],
      );
    }

    if (persian != null) {
      await _insertDemoChat(
        listingId: persian,
        buyerId: usman,
        sellerId: bilal,
        buyerUnread: 0,
        sellerUnread: 1,
        messages: [
          _DemoMessage(
            senderId: usman,
            body: 'Is the Persian kitten still available?',
            sentAt: now.subtract(const Duration(days: 3)),
          ),
          _DemoMessage(
            senderId: bilal,
            body:
                'She is. She is quiet, already litter trained and used to '
                'being brushed.',
            sentAt: now
                .subtract(const Duration(days: 3))
                .add(const Duration(minutes: 12)),
          ),
          _DemoMessage(
            senderId: usman,
            body: 'Great, thanks. I will think it over and message you.',
            sentAt: now.subtract(const Duration(hours: 20)),
          ),
        ],
      );
    }
  }

  Future<void> _insertDemoChat({
    required int listingId,
    required int buyerId,
    required int sellerId,
    required int buyerUnread,
    required int sellerUnread,
    required List<_DemoMessage> messages,
  }) async {
    if (messages.isEmpty) return;

    // Idempotent: an existing thread for this listing and pair is never
    // duplicated, so this can backfill older installs on every launch.
    final existing =
        await (_db.select(_db.conversations)..where(
              (row) =>
                  row.listingId.equals(listingId) &
                  row.buyerId.equals(buyerId) &
                  row.sellerId.equals(sellerId),
            ))
            .getSingleOrNull();
    if (existing != null) return;

    final sorted = [...messages]..sort((a, b) => a.sentAt.compareTo(b.sentAt));
    final last = sorted.last;
    final conversationId = await _db
        .into(_db.conversations)
        .insert(
          ConversationsCompanion.insert(
            listingId: listingId,
            buyerId: buyerId,
            sellerId: sellerId,
            createdAt: sorted.first.sentAt,
            lastMessageAt: last.sentAt,
            lastMessageBody: Value(last.body),
            lastMessageSenderId: Value(last.senderId),
            buyerUnread: Value(buyerUnread),
            sellerUnread: Value(sellerUnread),
          ),
        );

    for (var index = 0; index < sorted.length; index++) {
      final message = sorted[index];
      final isLastUnread =
          index == sorted.length - 1 && (buyerUnread > 0 || sellerUnread > 0);
      await _db
          .into(_db.messages)
          .insert(
            MessagesCompanion.insert(
              conversationId: conversationId,
              senderId: message.senderId,
              body: message.body,
              createdAt: message.sentAt,
              readAt: isLastUnread
                  ? const Value.absent()
                  : Value(message.sentAt.add(const Duration(minutes: 2))),
            ),
          );
    }
  }

  /// Wipes every local row and re-seeds the demo accounts and listings.
  Future<void> resetDemoData() async {
    await _db.clearAll();
    await _seedDemoUsers();
    await _seedDemoListings();
    await _seedDemoOffers();
    await _seedDemoChats();
  }

  Future<void> _seedDemoUsers() async {
    for (var index = 0; index < demoPeople.length; index++) {
      final person = demoPeople[index];
      final credential = await hasher.create(demoPassword);
      final createdAt = DateTime.now().subtract(
        Duration(days: 40 - (index * 7)),
      );
      await _dao.insertUser(
        UsersCompanion.insert(
          name: person.name,
          email: person.email,
          phone: person.phone,
          passwordHash: credential.hash,
          passwordSalt: credential.salt,
          passwordIterations: credential.iterations,
          createdAt: createdAt,
          lastActiveAt: Value(createdAt),
        ),
      );
    }
  }

  Future<void> _seedDemoListings() async {
    final ids = <String, int>{};
    for (final person in demoPeople) {
      final user = await _dao.userByEmail(person.email);
      if (user != null) ids[person.email] = user.id;
    }

    final amara = ids['amara@pawspot.pk'];
    final bilal = ids['bilal@pawspot.pk'];
    final sana = ids['sana@pawspot.pk'];
    final usman = ids['usman@pawspot.pk'];
    if (amara == null || bilal == null || sana == null || usman == null) {
      return;
    }

    final now = DateTime.now();
    final seeds = <_DemoListing>[
      _DemoListing(
        ownerId: amara,
        kind: ListingKind.sell,
        title: 'Biscuit, a gentle golden retriever pup',
        species: 'Dog',
        breed: 'Golden Retriever',
        ageMonths: 3,
        gender: ListingGender.male,
        city: 'Lahore',
        description:
            'Biscuit is calm for a puppy, sleeps through the night and loves '
            'children. He has had his first vaccinations and comes with his '
            'food and a familiar blanket.',
        pricePkr: 85000,
        photo: 'assets/demo/01-golden-retriever.jpg',
        hoursAgo: 3,
      ),
      _DemoListing(
        ownerId: sana,
        kind: ListingKind.sell,
        title: 'Playful tabby kitten, litter trained',
        species: 'Cat',
        breed: 'Tabby',
        ageMonths: 2,
        gender: ListingGender.male,
        city: 'Islamabad',
        description:
            'A curious little tabby who follows you from room to room. '
            'Litter trained, eating solid food and used to a quiet flat.',
        pricePkr: 15000,
        photo: 'assets/demo/06-kitten.jpg',
        hoursAgo: 9,
      ),
      _DemoListing(
        ownerId: bilal,
        kind: ListingKind.care,
        title: 'Evening feeding for two bunnies',
        species: 'Rabbit',
        breed: 'Holland Lop',
        ageMonths: 8,
        gender: ListingGender.female,
        city: 'Karachi',
        description:
            'We are away for a family wedding and need someone to drop by in '
            'the evenings. Top up hay and pellets, change the water and give '
            'them a little company.',
        careFrom: now.add(const Duration(days: 4)),
        careTo: now.add(const Duration(days: 10)),
        careRoutine:
            'Evenings around 6pm: hay, pellets, fresh water, quick '
            'check of the hutch.',
        isFree: true,
        status: 'assigned',
        photo: 'assets/demo/10-two-rabbits.jpg',
        hoursAgo: 20,
      ),
      _DemoListing(
        ownerId: usman,
        kind: ListingKind.sell,
        title: 'German shepherd, fully vaccinated',
        species: 'Dog',
        breed: 'German Shepherd',
        ageMonths: 18,
        gender: ListingGender.male,
        city: 'Rawalpindi',
        description:
            'Well trained, responds to sit, stay and come. Vaccination card '
            'is complete. Looking for a home with space to run and an owner '
            'who enjoys daily walks.',
        pricePkr: 95000,
        photo: 'assets/demo/05-german-shepherd.jpg',
        hoursAgo: 30,
      ),
      _DemoListing(
        ownerId: bilal,
        kind: ListingKind.sell,
        title: 'Persian kitten, litter trained',
        species: 'Cat',
        breed: 'Persian',
        ageMonths: 2,
        gender: ListingGender.female,
        city: 'Karachi',
        description:
            'A soft, quiet Persian kitten who is already litter trained and '
            'used to being brushed. She would suit a calm indoor home.',
        pricePkr: 45000,
        photo: 'assets/demo/02-persian-cat.jpg',
        hoursAgo: 44,
      ),
      _DemoListing(
        ownerId: sana,
        kind: ListingKind.care,
        title: 'Evening feeding for a grey cat',
        species: 'Cat',
        breed: 'Domestic Shorthair',
        ageMonths: 30,
        gender: ListingGender.female,
        city: 'Islamabad',
        description:
            'Noor is shy with strangers but settles once you sit quietly. I am '
            'travelling for work and need someone to feed her and scoop the '
            'litter for a week.',
        careFrom: now.add(const Duration(days: 6)),
        careTo: now.add(const Duration(days: 13)),
        careRoutine:
            'One wet pouch and fresh water in the evening. Litter '
            'scooped daily. No medication.',
        paymentOfferedPkr: 4000,
        status: 'completed',
        photo: 'assets/demo/08-cat-feeding.jpg',
        hoursAgo: 52,
      ),
      _DemoListing(
        ownerId: sana,
        kind: ListingKind.sell,
        title: 'Holland lop rabbit, very calm',
        species: 'Rabbit',
        breed: 'Holland Lop',
        ageMonths: 5,
        gender: ListingGender.female,
        city: 'Islamabad',
        description:
            'A gentle lop who is happy to sit on your lap and is used to '
            'children. Comes with her hutch, bowls and the rest of her hay.',
        pricePkr: 12000,
        photo: 'assets/demo/03-holland-lop.jpg',
        video: 'assets/demo/sample-video-rabbit.mp4',
        videoThumbnail: 'assets/demo/03-holland-lop.jpg',
        videoDurationMs: 10027,
        videoSizeBytes: 788493,
        hoursAgo: 68,
      ),
      _DemoListing(
        ownerId: bilal,
        kind: ListingKind.sell,
        title: 'Alexandrine parrot with cage',
        species: 'Bird',
        breed: 'Alexandrine',
        ageMonths: 14,
        gender: ListingGender.male,
        city: 'Karachi',
        description:
            'Hand-raised and talkative, though he prefers whistling to words. '
            'The cage, perch and food container are included. Needs a home '
            'with a few hours of company each day.',
        pricePkr: 18000,
        photo: 'assets/demo/04-alexandrine.jpg',
        hoursAgo: 80,
      ),
      _DemoListing(
        ownerId: amara,
        kind: ListingKind.care,
        title: 'Daily walks for Sheru while I travel',
        species: 'Dog',
        breed: 'Indie',
        ageMonths: 24,
        gender: ListingGender.male,
        city: 'Lahore',
        description:
            'Sheru is friendly with people and other dogs. I need two walks a '
            'day and someone to refill his water while I am away for work.',
        careFrom: now.add(const Duration(days: 2)),
        careTo: now.add(const Duration(days: 8)),
        careRoutine:
            'Morning and evening walks of about 30 minutes. Fresh '
            'water, no food changes.',
        paymentOfferedPkr: 6000,
        photo: 'assets/demo/07-indie-dog.jpg',
        hoursAgo: 96,
      ),
      _DemoListing(
        ownerId: usman,
        kind: ListingKind.care,
        title: 'Company for a senior beagle',
        species: 'Dog',
        breed: 'Beagle',
        ageMonths: 96,
        gender: ListingGender.male,
        city: 'Rawalpindi',
        description:
            'Bruno is old, gentle and mostly sleeps. He needs a short slow '
            'walk and someone to sit with him for an hour in the afternoon '
            'while the family is at work.',
        careFrom: now.subtract(const Duration(days: 20)),
        careTo: now.subtract(const Duration(days: 10)),
        careRoutine:
            'One slow 15-minute walk, medicine with his lunch, then '
            'quiet company. He is not good with stairs.',
        paymentOfferedPkr: 7000,
        status: 'expired',
        photo: 'assets/demo/09-senior-beagle.jpg',
        hoursAgo: 110,
      ),
    ];

    for (final seed in seeds) {
      final createdAt = now.subtract(Duration(hours: seed.hoursAgo));
      final id = await _db
          .into(_db.listings)
          .insert(
            ListingsCompanion.insert(
              ownerId: seed.ownerId,
              kind: seed.kind.dbValue,
              title: seed.title,
              species: seed.species,
              breed: Value(seed.breed),
              ageMonths: Value(seed.ageMonths),
              gender: seed.gender.dbValue,
              city: seed.city,
              description: seed.description,
              pricePkr: Value(seed.pricePkr),
              careFrom: Value(seed.careFrom),
              careTo: Value(seed.careTo),
              careRoutine: Value(seed.careRoutine),
              medicationNotes: Value(_demoMedication[seed.title]),
              behaviourNotes: Value(_demoBehaviour[seed.title]),
              paymentOfferedPkr: Value(seed.paymentOfferedPkr),
              isFree: Value(seed.isFree),
              coverPhotoPath: Value(seed.photo),
              photoCount: const Value(1),
              status: Value(
                seed.kind == ListingKind.care ? seed.status : 'active',
              ),
              createdAt: createdAt,
              updatedAt: createdAt,
            ),
          );
      await _db
          .into(_db.listingPhotos)
          .insert(
            ListingPhotosCompanion.insert(
              listingId: id,
              path: seed.photo,
              position: 0,
            ),
          );
      final videoPath = seed.video;
      if (videoPath != null) {
        await _db
            .into(_db.listingVideos)
            .insert(
              ListingVideosCompanion.insert(
                listingId: id,
                path: videoPath,
                thumbnailPath: seed.videoThumbnail ?? '',
                durationMs: seed.videoDurationMs ?? 0,
                sizeBytes: seed.videoSizeBytes ?? 0,
              ),
            );
      }
    }
  }
}

class _DemoMessage {
  const _DemoMessage({
    required this.senderId,
    required this.body,
    required this.sentAt,
  });

  final int senderId;
  final String body;
  final DateTime sentAt;
}

class _DemoListing {
  const _DemoListing({
    required this.ownerId,
    required this.kind,
    required this.title,
    required this.species,
    required this.breed,
    required this.ageMonths,
    required this.gender,
    required this.city,
    required this.description,
    required this.photo,
    required this.hoursAgo,
    this.status = 'open',
    this.pricePkr,
    this.careFrom,
    this.careTo,
    this.careRoutine,
    this.paymentOfferedPkr,
    this.isFree = false,
    this.video,
    this.videoThumbnail,
    this.videoDurationMs,
    this.videoSizeBytes,
  });

  final int ownerId;
  final ListingKind kind;
  final String title;
  final String species;
  final String breed;
  final int ageMonths;
  final ListingGender gender;
  final String city;
  final String description;
  final String photo;
  final int hoursAgo;
  final String status;
  final int? pricePkr;
  final DateTime? careFrom;
  final DateTime? careTo;
  final String? careRoutine;
  final int? paymentOfferedPkr;
  final bool isFree;
  final String? video;
  final String? videoThumbnail;
  final int? videoDurationMs;
  final int? videoSizeBytes;
}

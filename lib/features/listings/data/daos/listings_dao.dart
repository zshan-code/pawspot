import 'package:drift/drift.dart';

import '../../../../core/db/app_database.dart';
import '../../../../core/db/tables.dart';
import '../../domain/listing.dart';

part 'listings_dao.g.dart';

/// A listing and the display name of the person who posted it. Photo paths are
/// only loaded for the detail view; the feed uses the cover photo.
class ListingWithOwner {
  const ListingWithOwner(
    this.listing, {
    this.photoPaths = const [],
    this.video,
  });

  final Listing listing;
  final List<String> photoPaths;
  final ListingVideo? video;
}

/// All listing, photo, video and favourite SQL. The repository owns validation
/// and mapping; this class only knows tables and filters.
@DriftAccessor(
  tables: [Listings, ListingPhotos, ListingVideos, CareOffers, Favorites, Users],
)
class ListingsDao extends DatabaseAccessor<AppDatabase>
    with _$ListingsDaoMixin {
  ListingsDao(super.db);

  Expression<int> get _effectivePrice => CaseWhenExpression<int>(
    cases: [
      CaseWhen(
        listings.kind.equals(ListingKind.care.dbValue) & listings.isFree,
        then: const Constant(0),
      ),
      CaseWhen(
        listings.kind.equals(ListingKind.care.dbValue),
        then: listings.paymentOfferedPkr,
      ),
    ],
    orElse: listings.pricePkr,
  );

  Future<List<ListingWithOwner>> browse({
    required ListingFilter filter,
    ListingKind? kind,
    required int limit,
    required int offset,
  }) async {
    await expireCareRequests();
    final query = select(listings).join([
      innerJoin(users, users.id.equalsExp(listings.ownerId)),
      leftOuterJoin(
        listingVideos,
        listingVideos.listingId.equalsExp(listings.id),
      ),
    ]);

    final visible = switch (kind) {
      ListingKind.sell => listings.kind.equals(ListingKind.sell.dbValue) &
          listings.status.equals('active'),
      ListingKind.care => listings.kind.equals(ListingKind.care.dbValue) &
          listings.status.equals('open'),
      null =>
        (listings.kind.equals(ListingKind.sell.dbValue) &
                listings.status.equals('active')) |
            (listings.kind.equals(ListingKind.care.dbValue) &
                listings.status.equals('open')),
    };
    query.where(visible);

    if (kind == ListingKind.care) {
      if (filter.carePayment == CarePaymentFilter.free) {
        query.where(listings.isFree.equals(true));
      } else if (filter.carePayment == CarePaymentFilter.paid) {
        query.where(listings.isFree.equals(false));
      }
      final careStart = filter.careStart;
      if (careStart != null) {
        query.where(listings.careTo.isBiggerOrEqualValue(careStart));
      }
      final careEnd = filter.careEnd;
      if (careEnd != null) {
        query.where(listings.careFrom.isSmallerOrEqualValue(careEnd));
      }
    }
    final species = filter.species;
    if (species != null) {
      query.where(listings.species.equals(species));
    }
    final city = filter.city;
    if (city != null) {
      query.where(listings.city.equals(city));
    }

    final needle = filter.search
        .trim()
        .replaceAll('%', '')
        .replaceAll('_', ' ');
    if (needle.isNotEmpty) {
      query.where(
        listings.title.contains(needle) |
            listings.species.contains(needle) |
            listings.breed.contains(needle) |
            listings.city.contains(needle) |
            listings.description.contains(needle),
      );
    }

    final age = filter.age;
    if (age != ListingAgeBand.any) {
      query.where(listings.ageMonths.isNotNull());
      final min = age.minMonths;
      final max = age.maxMonths;
      if (min != null) {
        query.where(listings.ageMonths.isBiggerOrEqualValue(min));
      }
      if (max != null) {
        query.where(listings.ageMonths.isSmallerOrEqualValue(max));
      }
    }

    final minPrice = filter.minPricePkr;
    if (minPrice != null) {
      query.where(_effectivePrice.isBiggerOrEqualValue(minPrice));
    }
    final maxPrice = filter.maxPricePkr;
    if (maxPrice != null) {
      query.where(_effectivePrice.isSmallerOrEqualValue(maxPrice));
    }

    query.orderBy(_orderFor(filter.sort));
    query.limit(limit, offset: offset);
    final rows = await query.get();
    return rows.map(_withOwner).toList();
  }

  Future<ListingWithOwner?> findById(int id) async {
    await expireCareRequests();
    final query = select(listings).join([
      innerJoin(users, users.id.equalsExp(listings.ownerId)),
      leftOuterJoin(
        listingVideos,
        listingVideos.listingId.equalsExp(listings.id),
      ),
    ])..where(listings.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) return null;

    final photoRows =
        await (select(listingPhotos)
              ..where((photo) => photo.listingId.equals(id))
              ..orderBy([(photo) => OrderingTerm.asc(photo.position)]))
            .get();
    return ListingWithOwner(
      _mapListing(
        row.readTable(listings),
        row.readTable(users).name,
        row.readTable(users).phone,
        _readVideo(row),
      ),
      photoPaths: photoRows.map((photo) => photo.path).toList(),
      video: _readVideo(row),
    );
  }

  Future<List<ListingWithOwner>> byOwner(int ownerId) async {
    await expireCareRequests();
    final query = select(listings).join([
      innerJoin(users, users.id.equalsExp(listings.ownerId)),
      leftOuterJoin(
        listingVideos,
        listingVideos.listingId.equalsExp(listings.id),
      ),
    ]);
    query.where(listings.ownerId.equals(ownerId));
    query.orderBy([
      OrderingTerm.desc(listings.createdAt),
      OrderingTerm.desc(listings.id),
    ]);
    final rows = await query.get();
    final counts = await pendingOfferCountsFor(ownerId);
    return rows.map((row) {
      final base = _withOwner(row);
      return ListingWithOwner(
        base.listing.copyWith(offerCount: counts[base.listing.id] ?? 0),
        photoPaths: base.photoPaths,
        video: base.video,
      );
    }).toList();
  }

  Future<List<ListingWithOwner>> favoritesFor(int userId) async {
    await expireCareRequests();
    final query = select(listings).join([
      innerJoin(users, users.id.equalsExp(listings.ownerId)),
      innerJoin(favorites, favorites.listingId.equalsExp(listings.id)),
      leftOuterJoin(
        listingVideos,
        listingVideos.listingId.equalsExp(listings.id),
      ),
    ]);
    query.where(
      favorites.userId.equals(userId) &
          ((listings.kind.equals(ListingKind.sell.dbValue) &
                  listings.status.equals('active')) |
              (listings.kind.equals(ListingKind.care.dbValue) &
                  listings.status.equals('open'))),
    );
    query.orderBy([OrderingTerm.desc(favorites.createdAt)]);
    final rows = await query.get();
    return rows.map(_withOwner).toList();
  }

  Future<Set<int>> favoriteIds(int userId) async {
    final rows = await (select(
      favorites,
    )..where((favorite) => favorite.userId.equals(userId))).get();
    return rows.map((favorite) => favorite.listingId).toSet();
  }

  Future<bool> isFavorite({required int userId, required int listingId}) async {
    final row =
        await (select(favorites)..where(
              (favorite) =>
                  favorite.userId.equals(userId) &
                  favorite.listingId.equals(listingId),
            ))
            .getSingleOrNull();
    return row != null;
  }

  /// Returns the favourite state after the toggle.
  Future<bool> toggleFavorite({required int userId, required int listingId}) {
    return transaction(() async {
      final existing =
          await (select(favorites)..where(
                (favorite) =>
                    favorite.userId.equals(userId) &
                    favorite.listingId.equals(listingId),
              ))
              .getSingleOrNull();
      if (existing != null) {
        await (delete(favorites)..where(
              (favorite) =>
                  favorite.userId.equals(userId) &
                  favorite.listingId.equals(listingId),
            ))
            .go();
        return false;
      }
      await into(favorites).insert(
        FavoritesCompanion.insert(
          userId: userId,
          listingId: listingId,
          createdAt: DateTime.now(),
        ),
      );
      return true;
    });
  }

  Future<int> insertWithPhotos(
    ListingsCompanion listing,
    List<String> photoPaths, {
    ListingVideo? video,
  }) {
    return transaction(() async {
      final id = await into(listings).insert(listing);
      await _replacePhotos(id, photoPaths);
      await _replaceVideo(id, video);
      return id;
    });
  }

  Future<int> updateOwned({
    required int id,
    required int ownerId,
    required ListingsCompanion changes,
    required List<String> photoPaths,
    ListingVideo? video,
  }) {
    return transaction(() async {
      final changed =
          await (update(listings)..where(
                (listing) =>
                    listing.id.equals(id) & listing.ownerId.equals(ownerId),
              ))
              .write(changes);
      if (changed > 0) {
        await _replacePhotos(id, photoPaths);
        await _replaceVideo(id, video);
      }
      return changed;
    });
  }

  Future<int> deleteOwned({required int id, required int ownerId}) {
    return (delete(listings)..where(
          (listing) => listing.id.equals(id) & listing.ownerId.equals(ownerId),
        ))
        .go();
  }

  Future<int?> ownerOf(int id) async {
    final row = await (select(
      listings,
    )..where((listing) => listing.id.equals(id))).getSingleOrNull();
    return row?.ownerId;
  }

  /// Applies the automatic expiry rule. Called before reads so a request never
  /// stays Open after its end date.
  Future<void> expireCareRequests() async {
    final now = DateTime.now();
    await (update(listings)..where(
          (row) =>
              row.kind.equals(ListingKind.care.dbValue) &
              row.status.equals(CareStatus.open.dbValue) &
              row.careTo.isNotNull() &
              row.careTo.isSmallerThanValue(now),
        ))
        .write(
          ListingsCompanion(
            status: const Value('expired'),
            updatedAt: Value(now),
          ),
        );
  }

  Future<CareOffer?> existingOffer({
    required int listingId,
    required int caretakerId,
  }) async {
    final caretaker = alias(users, 'caretaker');
    final query = select(careOffers).join([
      innerJoin(caretaker, caretaker.id.equalsExp(careOffers.caretakerId)),
    ]);
    query.where(
      careOffers.listingId.equals(listingId) &
          careOffers.caretakerId.equals(caretakerId),
    );
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _mapOffer(row.readTable(careOffers), row.readTable(caretaker));
  }

  Future<CareOffer?> offerById(int id) async {
    final caretaker = alias(users, 'caretaker');
    final query = select(careOffers).join([
      innerJoin(caretaker, caretaker.id.equalsExp(careOffers.caretakerId)),
    ]);
    query.where(careOffers.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _mapOffer(row.readTable(careOffers), row.readTable(caretaker));
  }

  /// Owners see every offer on their request; caretakers see only their own.
  Future<List<CareOffer>> offersFor({
    required int listingId,
    required int viewerId,
  }) async {
    final owner = await ownerOf(listingId);
    if (owner == null) return const [];
    final caretaker = alias(users, 'caretaker');
    final query = select(careOffers).join([
      innerJoin(caretaker, caretaker.id.equalsExp(careOffers.caretakerId)),
    ]);
    query.where(careOffers.listingId.equals(listingId));
    if (viewerId != owner) {
      query.where(careOffers.caretakerId.equals(viewerId));
    }
    query.orderBy([OrderingTerm.desc(careOffers.createdAt)]);
    final rows = await query.get();
    return rows
        .map(
          (row) =>
              _mapOffer(row.readTable(careOffers), row.readTable(caretaker)),
        )
        .toList();
  }

  Future<List<CareOfferWithListing>> myOffers(int caretakerId) async {
    await expireCareRequests();
    final owner = alias(users, 'owner');
    final caretaker = alias(users, 'caretaker');
    final query = select(careOffers).join([
      innerJoin(listings, listings.id.equalsExp(careOffers.listingId)),
      innerJoin(owner, owner.id.equalsExp(listings.ownerId)),
      innerJoin(caretaker, caretaker.id.equalsExp(careOffers.caretakerId)),
    ]);
    query.where(careOffers.caretakerId.equals(caretakerId));
    query.orderBy([OrderingTerm.desc(careOffers.createdAt)]);
    final rows = await query.get();
    return rows.map((row) {
      final ownerRow = row.readTable(owner);
      return CareOfferWithListing(
        offer: _mapOffer(row.readTable(careOffers), row.readTable(caretaker)),
        listing: _mapListing(
          row.readTable(listings),
          ownerRow.name,
          ownerRow.phone,
          null,
        ),
      );
    }).toList();
  }

  Future<int> insertOffer(CareOffersCompanion offer) {
    return into(careOffers).insert(offer);
  }

  Future<CareOfferRow?> offerRow(int id) async {
    return (select(
      careOffers,
    )..where((row) => row.id.equals(id))).getSingleOrNull();
  }

  Future<int> withdrawOffer({
    required int offerId,
    required int caretakerId,
  }) {
    return (update(careOffers)..where(
          (row) =>
              row.id.equals(offerId) &
              row.caretakerId.equals(caretakerId) &
              row.status.equals(CareOfferStatus.pending.dbValue),
        ))
        .write(
          CareOffersCompanion(
            status: Value(CareOfferStatus.withdrawn.dbValue),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<bool> declineOffer({
    required int ownerId,
    required int offerId,
  }) {
    return transaction(() async {
      final offer = await offerRow(offerId);
      if (offer == null) return false;
      final listing = await _listingRow(offer.listingId);
      if (listing == null ||
          listing.ownerId != ownerId ||
          offer.status != CareOfferStatus.pending.dbValue) {
        return false;
      }
      await _setOfferStatus(offerId, CareOfferStatus.declined);
      return true;
    });
  }

  /// Accepting one offer assigns the request and declines every other pending
  /// offer in the same transaction.
  Future<bool> acceptOffer({
    required int ownerId,
    required int offerId,
  }) async {
    await expireCareRequests();
    return transaction(() async {
      final offer = await offerRow(offerId);
      if (offer == null) return false;
      final listing = await _listingRow(offer.listingId);
      if (listing == null ||
          listing.ownerId != ownerId ||
          listing.status != CareStatus.open.dbValue ||
          offer.status != CareOfferStatus.pending.dbValue) {
        return false;
      }

      await (update(careOffers)..where(
            (row) =>
                row.listingId.equals(offer.listingId) &
                row.status.equals(CareOfferStatus.pending.dbValue),
          ))
          .write(
            CareOffersCompanion(
              status: Value(CareOfferStatus.declined.dbValue),
              updatedAt: Value(DateTime.now()),
            ),
          );
      await _setOfferStatus(offerId, CareOfferStatus.accepted);
      await (update(listings)..where((row) => row.id.equals(offer.listingId)))
          .write(
            ListingsCompanion(
              status: Value(CareStatus.assigned.dbValue),
              updatedAt: Value(DateTime.now()),
            ),
          );
      return true;
    });
  }

  Future<int> setStatusOwned({
    required int id,
    required int ownerId,
    required CareStatus status,
  }) {
    return (update(listings)..where(
          (row) => row.id.equals(id) & row.ownerId.equals(ownerId),
        ))
        .write(
          ListingsCompanion(
            status: Value(status.dbValue),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<int> markSold({required int id, required int ownerId}) {
    return (update(listings)..where(
          (row) =>
              row.id.equals(id) &
              row.ownerId.equals(ownerId) &
              row.kind.equals(ListingKind.sell.dbValue),
        ))
        .write(
          ListingsCompanion(
            status: const Value('sold'),
            updatedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<Map<int, int>> pendingOfferCountsFor(int ownerId) async {
    final count = careOffers.id.count();
    final query = selectOnly(careOffers).join([
      innerJoin(listings, listings.id.equalsExp(careOffers.listingId)),
    ]);
    query.addColumns([careOffers.listingId, count]);
    query.where(
      listings.ownerId.equals(ownerId) &
          careOffers.status.equals(CareOfferStatus.pending.dbValue),
    );
    query.groupBy([careOffers.listingId]);
    final rows = await query.get();
    return {
      for (final row in rows)
        row.read(careOffers.listingId)!: row.read(count) ?? 0,
    };
  }

  Future<ListingRow?> _listingRow(int id) {
    return (select(
      listings,
    )..where((row) => row.id.equals(id))).getSingleOrNull();
  }

  Future<void> _setOfferStatus(int id, CareOfferStatus status) async {
    await (update(careOffers)..where((row) => row.id.equals(id))).write(
      CareOffersCompanion(
        status: Value(status.dbValue),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  CareOffer _mapOffer(CareOfferRow row, User caretaker) {
    return CareOffer(
      id: row.id,
      listingId: row.listingId,
      caretakerId: row.caretakerId,
      caretakerName: caretaker.name,
      caretakerPhone: caretaker.phone,
      caretakerAvatarPath: caretaker.avatarPath,
      message: row.message,
      experience: CareExperience.fromDb(row.experience),
      availability: row.availability,
      proposedPricePkr: row.proposedPricePkr,
      status: CareOfferStatus.fromDb(row.status),
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  Future<List<String>> cities() async {
    await expireCareRequests();
    final rows =
        await (selectOnly(listings)
              ..addColumns([listings.city])
              ..where(listings.status.equals('active'))
              ..orderBy([OrderingTerm.asc(listings.city)]))
            .get();
    return {
      for (final row in rows)
        if (row.read(listings.city) case final String city) city,
    }.toList();
  }

  Future<List<String>> species() async {
    await expireCareRequests();
    final rows =
        await (selectOnly(listings)
              ..addColumns([listings.species])
              ..where(listings.status.equals('active'))
              ..orderBy([OrderingTerm.asc(listings.species)]))
            .get();
    return {
      for (final row in rows)
        if (row.read(listings.species) case final String species) species,
    }.toList();
  }

  Future<void> _replacePhotos(int listingId, List<String> paths) async {
    await (delete(
      listingPhotos,
    )..where((photo) => photo.listingId.equals(listingId))).go();
    if (paths.isEmpty) return;
    await batch((batch) {
      batch.insertAll(listingPhotos, [
        for (var index = 0; index < paths.length; index++)
          ListingPhotosCompanion.insert(
            listingId: listingId,
            path: paths[index],
            position: index,
          ),
      ]);
    });
  }

  Future<void> _replaceVideo(int listingId, ListingVideo? video) async {
    await (delete(
      listingVideos,
    )..where((row) => row.listingId.equals(listingId))).go();
    if (video == null) return;
    await into(listingVideos).insert(
      ListingVideosCompanion.insert(
        listingId: listingId,
        path: video.path,
        thumbnailPath: video.thumbnailPath,
        durationMs: video.duration.inMilliseconds,
        sizeBytes: video.sizeBytes,
      ),
    );
  }

  List<OrderingTerm> _orderFor(ListingSort sort) {
    return switch (sort) {
      ListingSort.newest => [
        OrderingTerm.desc(listings.createdAt),
        OrderingTerm.desc(listings.id),
      ],
      ListingSort.soonest => [
        OrderingTerm.asc(listings.careFrom, nulls: NullsOrder.last),
        OrderingTerm.desc(listings.createdAt),
      ],
      ListingSort.priceLow => [
        OrderingTerm.asc(_effectivePrice, nulls: NullsOrder.last),
        OrderingTerm.desc(listings.createdAt),
      ],
      ListingSort.priceHigh => [
        OrderingTerm.desc(_effectivePrice, nulls: NullsOrder.last),
        OrderingTerm.desc(listings.createdAt),
      ],
    };
  }

  ListingWithOwner _withOwner(TypedResult row) {
    return ListingWithOwner(
      _mapListing(
        row.readTable(listings),
        row.readTable(users).name,
        row.readTable(users).phone,
        _readVideo(row),
      ),
      video: _readVideo(row),
    );
  }

  ListingVideo? _readVideo(TypedResult row) {
    final video = row.readTableOrNull(listingVideos);
    return video == null ? null : _mapVideo(video);
  }

  ListingVideo _mapVideo(ListingVideoRow row) {
    return ListingVideo(
      path: row.path,
      thumbnailPath: row.thumbnailPath,
      duration: Duration(milliseconds: row.durationMs),
      sizeBytes: row.sizeBytes,
    );
  }

  Listing _mapListing(
    ListingRow row,
    String ownerName,
    String ownerPhone,
    ListingVideo? video,
  ) {
    return Listing(
      id: row.id,
      ownerId: row.ownerId,
      ownerName: ownerName,
      ownerPhone: ownerPhone,
      kind: ListingKind.fromDb(row.kind),
      title: row.title,
      species: row.species,
      breed: row.breed,
      ageMonths: row.ageMonths,
      gender: ListingGender.fromDb(row.gender),
      city: row.city,
      description: row.description,
      pricePkr: row.pricePkr,
      careFrom: row.careFrom,
      careTo: row.careTo,
      careRoutine: row.careRoutine,
      medicationNotes: row.medicationNotes,
      behaviourNotes: row.behaviourNotes,
      paymentOfferedPkr: row.paymentOfferedPkr,
      isFree: row.isFree,
      coverPhotoPath: row.coverPhotoPath,
      photoCount: row.photoCount,
      status: row.status,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
      video: video,
    );
  }
}

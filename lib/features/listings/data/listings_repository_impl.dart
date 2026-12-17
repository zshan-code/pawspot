import 'package:drift/drift.dart';

import '../../../../core/db/app_database.dart';
import '../../../../core/media/media_service.dart';
import '../domain/listing.dart';
import '../domain/listing_validators.dart';
import '../domain/listings_repository.dart';
import 'daos/listings_dao.dart';

/// Local implementation of [ListingsRepository]. Validation happens here as
/// well as in the form, so a direct write cannot store an invalid listing.
class ListingsRepositoryImpl implements ListingsRepository {
  ListingsRepositoryImpl({
    required AppDatabase database,
    this.media = const NoopMediaService(),
  }) : _dao = database.listingsDao;

  final ListingsDao _dao;
  final MediaService media;

  @override
  Future<ListingPage> browse({
    required ListingFilter filter,
    ListingKind? kind,
    int limit = 20,
    int offset = 0,
  }) async {
    final rows = await _dao.browse(
      filter: filter,
      kind: kind,
      limit: limit + 1,
      offset: offset,
    );
    final hasMore = rows.length > limit;
    final visible = hasMore ? rows.take(limit) : rows;
    return ListingPage(
      items: visible.map(_toListing).toList(),
      hasMore: hasMore,
    );
  }

  @override
  Future<Listing?> findById(int id) async {
    final result = await _dao.findById(id);
    if (result == null) return null;
    return result.listing.copyWith(photoPaths: result.photoPaths);
  }

  @override
  Future<List<Listing>> myListings(int ownerId) async {
    final rows = await _dao.byOwner(ownerId);
    return rows.map(_toListing).toList();
  }

  @override
  Future<List<Listing>> myCareRequests(int ownerId) async {
    final rows = await _dao.byOwner(ownerId);
    return rows
        .map(_toListing)
        .where((listing) => listing.isCare)
        .toList();
  }

  @override
  Future<List<Listing>> favorites(int userId) async {
    final rows = await _dao.favoritesFor(userId);
    return rows.map(_toListing).toList();
  }

  @override
  Future<Set<int>> favoriteIds(int userId) => _dao.favoriteIds(userId);

  @override
  Future<bool> toggleFavorite({required int userId, required int listingId}) {
    return _dao.toggleFavorite(userId: userId, listingId: listingId);
  }

  @override
  Future<Listing> create({
    required int ownerId,
    required ListingInput input,
  }) async {
    _ensureValid(input);
    final now = DateTime.now();
    final id = await _dao.insertWithPhotos(
      _insertCompanion(ownerId: ownerId, input: input, now: now),
      _cleanPaths(input.photoPaths),
      video: input.video,
    );
    final created = await findById(id);
    if (created == null) {
      throw const ListingFailure('The listing could not be saved.');
    }
    return created;
  }

  @override
  Future<Listing> update({
    required int ownerId,
    required int listingId,
    required ListingInput input,
  }) async {
    _ensureValid(input);
    final owner = await _dao.ownerOf(listingId);
    if (owner == null) {
      throw const ListingFailure('This listing no longer exists.');
    }
    if (owner != ownerId) {
      throw const ListingFailure('You can only edit your own listing.');
    }
    final existing = await findById(listingId);
    if (existing == null) {
      throw const ListingFailure('This listing no longer exists.');
    }

    final changed = await _dao.updateOwned(
      id: listingId,
      ownerId: ownerId,
      changes: _updateCompanion(input: input, now: DateTime.now()),
      photoPaths: _cleanPaths(input.photoPaths),
      video: input.video,
    );
    if (changed == 0) {
      throw const ListingFailure('This listing could not be updated.');
    }
    await _deleteRemovedMedia(existing: existing, input: input);
    final updated = await findById(listingId);
    if (updated == null) {
      throw const ListingFailure('This listing no longer exists.');
    }
    return updated;
  }

  @override
  Future<Listing> setCareStatus({
    required int ownerId,
    required int listingId,
    required CareStatus status,
  }) async {
    final existing = await findById(listingId);
    if (existing == null) {
      throw const ListingFailure('This request no longer exists.');
    }
    if (existing.ownerId != ownerId) {
      throw const ListingFailure('You can only manage your own request.');
    }
    if (!existing.isCare) {
      throw const ListingFailure('Only care requests have this status.');
    }
    final problem = ListingValidators.careStatusChange(
      from: existing.careStatus,
      to: status,
    );
    if (problem != null) throw ListingFailure(problem);

    final changed = await _dao.setStatusOwned(
      id: listingId,
      ownerId: ownerId,
      status: status,
    );
    if (changed == 0) {
      throw const ListingFailure('This request could not be updated.');
    }
    final updated = await findById(listingId);
    if (updated == null) {
      throw const ListingFailure('This request no longer exists.');
    }
    return updated;
  }

  @override
  Future<Listing> markSold({
    required int ownerId,
    required int listingId,
  }) async {
    final existing = await findById(listingId);
    if (existing == null) {
      throw const ListingFailure('This listing no longer exists.');
    }
    if (existing.ownerId != ownerId) {
      throw const ListingFailure('You can only mark your own listing sold.');
    }
    if (!existing.isSell) {
      throw const ListingFailure('Only sale listings can be marked sold.');
    }
    if (existing.isSold) {
      throw const ListingFailure('This listing is already sold.');
    }
    final changed = await _dao.markSold(id: listingId, ownerId: ownerId);
    if (changed == 0) {
      throw const ListingFailure('This listing could not be updated.');
    }
    final updated = await findById(listingId);
    if (updated == null) {
      throw const ListingFailure('This listing no longer exists.');
    }
    return updated;
  }

  @override
  Future<List<CareOffer>> offersFor({
    required int listingId,
    required int viewerId,
  }) {
    return _dao.offersFor(listingId: listingId, viewerId: viewerId);
  }

  @override
  Future<CareOffer?> myOffer({
    required int listingId,
    required int caretakerId,
  }) {
    return _dao.existingOffer(listingId: listingId, caretakerId: caretakerId);
  }

  @override
  Future<CareOffer> submitOffer({
    required int listingId,
    required int caretakerId,
    required CareOfferInput input,
  }) async {
    final problem = ListingValidators.offer(input);
    if (problem != null) throw ListingFailure(problem);

    final listing = await findById(listingId);
    if (listing == null) {
      throw const ListingFailure('This request no longer exists.');
    }
    if (!listing.isCare) {
      throw const ListingFailure('Offers are only for care requests.');
    }
    if (listing.ownerId == caretakerId) {
      throw const ListingFailure('You cannot offer on your own request.');
    }
    if (!listing.isCareOpen) {
      throw const ListingFailure('This request is no longer open for offers.');
    }
    final existing = await _dao.existingOffer(
      listingId: listingId,
      caretakerId: caretakerId,
    );
    if (existing != null) {
      throw const ListingFailure('You have already offered to help here.');
    }

    final now = DateTime.now();
    await _dao.insertOffer(
      CareOffersCompanion.insert(
        listingId: listingId,
        caretakerId: caretakerId,
        message: input.message.trim(),
        experience: input.experience.dbValue,
        availability: input.availability.trim(),
        proposedPricePkr: Value(input.proposedPricePkr),
        createdAt: now,
        updatedAt: now,
      ),
    );
    final created = await _dao.existingOffer(
      listingId: listingId,
      caretakerId: caretakerId,
    );
    if (created == null) {
      throw const ListingFailure('The offer could not be saved.');
    }
    return created;
  }

  @override
  Future<CareOffer> acceptOffer({
    required int ownerId,
    required int offerId,
  }) async {
    final accepted = await _dao.acceptOffer(ownerId: ownerId, offerId: offerId);
    if (!accepted) {
      throw const ListingFailure('This offer can no longer be accepted.');
    }
    final offer = await _dao.offerById(offerId);
    if (offer == null) {
      throw const ListingFailure('This offer no longer exists.');
    }
    return offer;
  }

  @override
  Future<void> declineOffer({
    required int ownerId,
    required int offerId,
  }) async {
    final declined = await _dao.declineOffer(
      ownerId: ownerId,
      offerId: offerId,
    );
    if (!declined) {
      throw const ListingFailure('This offer can no longer be declined.');
    }
  }

  @override
  Future<void> withdrawOffer({
    required int caretakerId,
    required int offerId,
  }) async {
    final changed = await _dao.withdrawOffer(
      offerId: offerId,
      caretakerId: caretakerId,
    );
    if (changed == 0) {
      throw const ListingFailure('This offer can no longer be withdrawn.');
    }
  }

  @override
  Future<List<CareOfferWithListing>> myOffers(int caretakerId) {
    return _dao.myOffers(caretakerId);
  }

  @override
  Future<void> delete({required int ownerId, required int listingId}) async {    final existing = await findById(listingId);
    final deleted = await _dao.deleteOwned(id: listingId, ownerId: ownerId);
    if (deleted == 0) {
      throw const ListingFailure('You can only delete your own listing.');
    }
    if (existing != null) {
      await media.deleteFiles(_mediaPathsOf(existing));
    }
  }

  /// Files that belonged to the old listing but are no longer referenced.
  Future<void> _deleteRemovedMedia({
    required Listing existing,
    required ListingInput input,
  }) async {
    final keptPhotos = _cleanPaths(input.photoPaths).toSet();
    final removed = <String>[
      ...existing.photoPaths.where((path) => !keptPhotos.contains(path)),
    ];

    final oldVideo = existing.video;
    final newVideo = input.video;
    if (oldVideo != null &&
        (newVideo == null || newVideo.path != oldVideo.path)) {
      removed.add(oldVideo.path);
      if (oldVideo.thumbnailPath.isNotEmpty) {
        removed.add(oldVideo.thumbnailPath);
      }
    }
    await media.deleteFiles(removed);
  }

  List<String> _mediaPathsOf(Listing listing) {
    return [
      ...listing.photoPaths,
      if (listing.video case final video?) ...[
        video.path,
        if (video.thumbnailPath.isNotEmpty) video.thumbnailPath,
      ],
    ];
  }

  @override
  Future<ListingFilterOptions> filterOptions() async {
    final values = await Future.wait([_dao.species(), _dao.cities()]);
    return ListingFilterOptions(species: values[0], cities: values[1]);
  }

  void _ensureValid(ListingInput input) {
    final problem = ListingValidators.input(input);
    if (problem != null) throw ListingFailure(problem);
  }

  ListingsCompanion _insertCompanion({
    required int ownerId,
    required ListingInput input,
    required DateTime now,
  }) {
    return ListingsCompanion.insert(
      ownerId: ownerId,
      kind: input.kind.dbValue,
      title: input.title.trim(),
      species: input.species.trim(),
      breed: Value(input.breed.trim()),
      ageMonths: Value(input.ageMonths),
      gender: input.gender.dbValue,
      city: input.city.trim(),
      description: input.description.trim(),
      pricePkr: Value(_priceFor(input)),
      careFrom: Value(_careFromFor(input)),
      careTo: Value(_careToFor(input)),
      careRoutine: Value(_routineFor(input)),
      medicationNotes: Value(_notesFor(input.medicationNotes)),
      behaviourNotes: Value(_notesFor(input.behaviourNotes)),
      paymentOfferedPkr: Value(_paymentFor(input)),
      isFree: Value(input.kind == ListingKind.care && input.isFree),
      coverPhotoPath: Value(_coverFor(input)),
      photoCount: Value(_cleanPaths(input.photoPaths).length),
      status: Value(
        input.kind == ListingKind.care
            ? CareStatus.open.dbValue
            : 'active',
      ),
      createdAt: now,
      updatedAt: now,
    );
  }

  ListingsCompanion _updateCompanion({
    required ListingInput input,
    required DateTime now,
  }) {
    return ListingsCompanion(
      kind: Value(input.kind.dbValue),
      title: Value(input.title.trim()),
      species: Value(input.species.trim()),
      breed: Value(input.breed.trim()),
      ageMonths: Value(input.ageMonths),
      gender: Value(input.gender.dbValue),
      city: Value(input.city.trim()),
      description: Value(input.description.trim()),
      pricePkr: Value(_priceFor(input)),
      careFrom: Value(_careFromFor(input)),
      careTo: Value(_careToFor(input)),
      careRoutine: Value(_routineFor(input)),
      medicationNotes: Value(_notesFor(input.medicationNotes)),
      behaviourNotes: Value(_notesFor(input.behaviourNotes)),
      paymentOfferedPkr: Value(_paymentFor(input)),
      isFree: Value(input.kind == ListingKind.care && input.isFree),
      coverPhotoPath: Value(_coverFor(input)),
      photoCount: Value(_cleanPaths(input.photoPaths).length),
      updatedAt: Value(now),
    );
  }

  int? _priceFor(ListingInput input) =>
      input.kind == ListingKind.sell ? input.pricePkr : null;

  DateTime? _careFromFor(ListingInput input) =>
      input.kind == ListingKind.care ? input.careFrom : null;

  DateTime? _careToFor(ListingInput input) =>
      input.kind == ListingKind.care ? input.careTo : null;

  String? _routineFor(ListingInput input) {
    if (input.kind != ListingKind.care) return null;
    final routine = input.careRoutine?.trim();
    return routine == null || routine.isEmpty ? null : routine;
  }

  String? _notesFor(String? value) {
    final notes = value?.trim();
    return notes == null || notes.isEmpty ? null : notes;
  }

  int? _paymentFor(ListingInput input) {
    if (input.kind != ListingKind.care || input.isFree) return null;
    return input.paymentOfferedPkr;
  }

  String? _coverFor(ListingInput input) {
    final paths = _cleanPaths(input.photoPaths);
    return paths.isEmpty ? null : paths.first;
  }

  List<String> _cleanPaths(List<String> paths) {
    return paths
        .map((path) => path.trim())
        .where((path) => path.isNotEmpty)
        .take(5)
        .toList();
  }

  Listing _toListing(ListingWithOwner row) =>
      row.listing.copyWith(photoPaths: row.photoPaths);
}

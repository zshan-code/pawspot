import 'listing.dart';

/// Local-only listing access. Every query is the same on Android, iOS and the
/// Chrome preview; only the drift executor differs.
abstract class ListingsRepository {
  Future<ListingPage> browse({
    required ListingFilter filter,
    ListingKind? kind,
    int limit,
    int offset,
  });

  Future<Listing?> findById(int id);

  Future<List<Listing>> myListings(int ownerId);

  /// Care requests this person owns, including assigned/completed/expired.
  Future<List<Listing>> myCareRequests(int ownerId);

  Future<List<Listing>> favorites(int userId);

  Future<Set<int>> favoriteIds(int userId);

  /// Returns the new favourite state.
  Future<bool> toggleFavorite({
    required int userId,
    required int listingId,
  });

  Future<Listing> create({required int ownerId, required ListingInput input});

  Future<Listing> update({
    required int ownerId,
    required int listingId,
    required ListingInput input,
  });

  /// Owner-driven lifecycle move. Assignment happens through [acceptOffer].
  Future<Listing> setCareStatus({
    required int ownerId,
    required int listingId,
    required CareStatus status,
  });

  /// Marks a sell listing sold; it disappears from feeds immediately.
  Future<Listing> markSold({required int ownerId, required int listingId});

  Future<List<CareOffer>> offersFor({
    required int listingId,
    required int viewerId,
  });

  Future<CareOffer?> myOffer({
    required int listingId,
    required int caretakerId,
  });

  Future<CareOffer> submitOffer({
    required int listingId,
    required int caretakerId,
    required CareOfferInput input,
  });

  Future<CareOffer> acceptOffer({
    required int ownerId,
    required int offerId,
  });

  Future<void> declineOffer({required int ownerId, required int offerId});

  Future<void> withdrawOffer({
    required int caretakerId,
    required int offerId,
  });

  Future<List<CareOfferWithListing>> myOffers(int caretakerId);

  Future<void> delete({required int ownerId, required int listingId});

  Future<ListingFilterOptions> filterOptions();
}

/// A recoverable listing problem with a message safe to show in the UI.
class ListingFailure implements Exception {
  const ListingFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

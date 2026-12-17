import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../../data/listings_repository_impl.dart';
import '../../domain/listing.dart';
import '../../domain/listings_repository.dart';

final listingsRepositoryProvider = Provider<ListingsRepository>((ref) {
  return ListingsRepositoryImpl(
    database: ref.watch(appDatabaseProvider),
    media: ref.watch(mediaServiceProvider),
  );
});

/// Bumped after a create, edit or delete so every derived list reloads. Feed
/// controllers do not watch this (that would reset their scroll position);
/// screens invalidate the feed family explicitly after a write.
final listingsRevisionProvider = NotifierProvider<ListingsRevision, int>(
  ListingsRevision.new,
);

class ListingsRevision extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state = state + 1;
}

@immutable
class FeedState {
  const FeedState({
    required this.items,
    required this.hasMore,
    required this.filter,
    this.loadingMore = false,
  });

  final List<Listing> items;
  final bool hasMore;
  final ListingFilter filter;
  final bool loadingMore;

  FeedState copyWith({
    List<Listing>? items,
    bool? hasMore,
    ListingFilter? filter,
    bool? loadingMore,
  }) {
    return FeedState(
      items: items ?? this.items,
      hasMore: hasMore ?? this.hasMore,
      filter: filter ?? this.filter,
      loadingMore: loadingMore ?? this.loadingMore,
    );
  }
}

/// A paginated feed for Home (null), Sell or Care. The filter lives in the
/// controller so pull-to-refresh and "load more" share one query.
final feedProvider =
    AsyncNotifierProvider.family<FeedController, FeedState, ListingKind?>(
      FeedController.new,
    );

class FeedController extends AsyncNotifier<FeedState> {
  FeedController(this.kind);

  final ListingKind? kind;
  ListingFilter _filter = const ListingFilter();
  int _request = 0;

  @override
  Future<FeedState> build() async {
    ref.watch(sessionEpochProvider);
    _filter = const ListingFilter();
    return _fetchFirst();
  }

  Future<FeedState> _fetchFirst() async {
    final page = await ref
        .read(listingsRepositoryProvider)
        .browse(
          filter: _filter,
          kind: kind,
          limit: AppConstants.pageSize,
          offset: 0,
        );
    return FeedState(items: page.items, hasMore: page.hasMore, filter: _filter);
  }

  Future<void> setFilter(ListingFilter filter) async {
    _filter = filter;
    final request = ++_request;
    state = const AsyncLoading<FeedState>();
    final result = await AsyncValue.guard(_fetchFirst);
    if (request != _request) return;
    state = result;
  }

  Future<void> refresh() async {
    final request = ++_request;
    final result = await AsyncValue.guard(_fetchFirst);
    if (request != _request) return;
    state = result;
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore) return;

    state = AsyncData(current.copyWith(loadingMore: true));
    final request = _request;
    try {
      final page = await ref
          .read(listingsRepositoryProvider)
          .browse(
            filter: _filter,
            kind: kind,
            limit: AppConstants.pageSize,
            offset: current.items.length,
          );
      if (request != _request) return;
      final latest = state.value;
      if (latest == null) return;
      final seen = latest.items.map((listing) => listing.id).toSet();
      state = AsyncData(
        latest.copyWith(
          items: [
            ...latest.items,
            ...page.items.where((listing) => !seen.contains(listing.id)),
          ],
          hasMore: page.hasMore,
          loadingMore: false,
        ),
      );
    } catch (_) {
      if (request != _request) return;
      final latest = state.value;
      if (latest != null) {
        state = AsyncData(latest.copyWith(loadingMore: false));
      }
      rethrow;
    }
  }
}

/// The active account's favourites. Optimistic so the heart responds at once;
/// a repository failure rolls back.
final favoriteIdsProvider =
    AsyncNotifierProvider<FavoriteIdsController, Set<int>>(
      FavoriteIdsController.new,
    );

class FavoriteIdsController extends AsyncNotifier<Set<int>> {
  @override
  Future<Set<int>> build() async {
    ref.watch(sessionEpochProvider);
    final user = ref.watch(
      sessionControllerProvider.select((session) => session.user),
    );
    if (user == null) return const {};
    return ref.read(listingsRepositoryProvider).favoriteIds(user.id);
  }

  Future<void> toggle(int listingId) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) {
      throw const ListingFailure('Sign in to save favourites.');
    }

    final previous = state.value ?? const <int>{};
    final optimistic = {...previous};
    if (!optimistic.remove(listingId)) optimistic.add(listingId);
    state = AsyncData(optimistic);

    try {
      final isFavorite = await ref
          .read(listingsRepositoryProvider)
          .toggleFavorite(userId: user.id, listingId: listingId);
      final confirmed = {...previous};
      if (isFavorite) {
        confirmed.add(listingId);
      } else {
        confirmed.remove(listingId);
      }
      state = AsyncData(confirmed);
      ref.read(listingsRevisionProvider.notifier).bump();
    } catch (_) {
      state = AsyncData(previous);
      rethrow;
    }
  }
}

final favoriteListingsProvider = FutureProvider<List<Listing>>((ref) {
  ref.watch(sessionEpochProvider);
  ref.watch(listingsRevisionProvider);
  final user = ref.watch(
    sessionControllerProvider.select((session) => session.user),
  );
  if (user == null) return const [];
  return ref.read(listingsRepositoryProvider).favorites(user.id);
});

final myListingsProvider = FutureProvider<List<Listing>>((ref) {
  ref.watch(sessionEpochProvider);
  ref.watch(listingsRevisionProvider);
  final user = ref.watch(
    sessionControllerProvider.select((session) => session.user),
  );
  if (user == null) return const [];
  return ref.read(listingsRepositoryProvider).myListings(user.id);
});

final myCareRequestsProvider = FutureProvider<List<Listing>>((ref) {
  ref.watch(sessionEpochProvider);
  ref.watch(listingsRevisionProvider);
  final user = ref.watch(
    sessionControllerProvider.select((session) => session.user),
  );
  if (user == null) return const [];
  return ref.read(listingsRepositoryProvider).myCareRequests(user.id);
});

/// Offers on one request for the active account. Owners see everyone's;
/// caretakers only see their own offer.
final careOffersProvider =
    FutureProvider.family<List<CareOffer>, int>((ref, listingId) {
      ref.watch(sessionEpochProvider);
      ref.watch(listingsRevisionProvider);
      final user = ref.watch(
        sessionControllerProvider.select((session) => session.user),
      );
      if (user == null) return const [];
      return ref
          .read(listingsRepositoryProvider)
          .offersFor(listingId: listingId, viewerId: user.id);
    });

final myOffersProvider = FutureProvider<List<CareOfferWithListing>>((ref) {
  ref.watch(sessionEpochProvider);
  ref.watch(listingsRevisionProvider);
  final user = ref.watch(
    sessionControllerProvider.select((session) => session.user),
  );
  if (user == null) return const [];
  return ref.read(listingsRepositoryProvider).myOffers(user.id);
});

final listingDetailProvider = FutureProvider.family<Listing?, int>((ref, id) {
  ref.watch(sessionEpochProvider);
  ref.watch(listingsRevisionProvider);
  return ref.read(listingsRepositoryProvider).findById(id);
});

final listingFilterOptionsProvider = FutureProvider<ListingFilterOptions>((
  ref,
) {
  ref.watch(listingsRevisionProvider);
  return ref.read(listingsRepositoryProvider).filterOptions();
});

/// Invalidate after a write so every feed and option list refetches on next
/// view. Called from create, edit and delete flows.
void invalidateListingFeeds(WidgetRef ref) {
  ref.invalidate(feedProvider);
  ref.invalidate(listingFilterOptionsProvider);
  ref.invalidate(listingDetailProvider);
  ref.invalidate(myListingsProvider);
  ref.invalidate(myCareRequestsProvider);
  ref.invalidate(careOffersProvider);
  ref.invalidate(myOffersProvider);
}

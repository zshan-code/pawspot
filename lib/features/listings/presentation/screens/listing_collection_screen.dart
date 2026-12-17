import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../../domain/listing.dart';
import '../controllers/listing_providers.dart';
import '../widgets/favorite_button.dart';
import '../widgets/listing_card.dart';

/// "My listings" and "Favourites" share one responsive grid and the same
/// empty/loading/error language. Only the source and card actions differ.
class ListingCollectionScreen extends ConsumerWidget {
  const ListingCollectionScreen._({
    required this.title,
    required this.icon,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.provider,
    required this.showOwnerActions,
  });

  factory ListingCollectionScreen.myListings() => const ListingCollectionScreen._(
    title: 'My listings',
    icon: LucideIcons.tag,
    emptyTitle: 'Nothing posted yet',
    emptyMessage:
        'When you post an animal or ask for care, it will live here so you '
        'can edit or remove it.',
    provider: ListingCollection.myListings,
    showOwnerActions: true,
  );

  factory ListingCollectionScreen.favorites() => const ListingCollectionScreen._(
    title: 'Favourites',
    icon: LucideIcons.heart,
    emptyTitle: 'No favourites yet',
    emptyMessage:
        'Tap the heart on any listing and it will be waiting here, even '
        'without a connection.',
    provider: ListingCollection.favorites,
    showOwnerActions: false,
  );

  final String title;
  final IconData icon;
  final String emptyTitle;
  final String emptyMessage;
  final ListingCollection provider;
  final bool showOwnerActions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = switch (provider) {
      ListingCollection.myListings => ref.watch(myListingsProvider),
      ListingCollection.favorites => ref.watch(favoriteListingsProvider),
    };
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            if (provider == ListingCollection.myListings) {
              ref.invalidate(myListingsProvider);
            } else {
              ref.invalidate(favoriteListingsProvider);
            }
            await switch (provider) {
              ListingCollection.myListings => ref.read(myListingsProvider.future),
              ListingCollection.favorites => ref.read(favoriteListingsProvider.future),
            };
          },
          child: async.when(
            loading: () => const _CollectionSkeleton(),
            error: (_, _) => AppErrorState(
              message:
                  'These listings could not be read. Nothing left this device.',
              onRetry: () {
                if (provider == ListingCollection.myListings) {
                  ref.invalidate(myListingsProvider);
                } else {
                  ref.invalidate(favoriteListingsProvider);
                }
              },
            ),
            data: (listings) {
              if (listings.isEmpty) {
                return ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.55,
                      child: AppEmptyState(
                        icon: icon,
                        title: emptyTitle,
                        message: emptyMessage,
                        action: provider == ListingCollection.myListings
                            ? FilledButton.icon(
                                onPressed: () => context.push(
                                  '${AppRoutes.createListing}?kind='
                                  '${ListingKind.sell.dbValue}',
                                ),
                                icon: const Icon(LucideIcons.plus, size: 18),
                                label: const Text('Post a listing'),
                              )
                            : null,
                      ),
                    ),
                  ],
                );
              }

              return LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 1080
                      ? 4
                      : constraints.maxWidth >= 820
                      ? 3
                      : constraints.maxWidth >= 560
                      ? 2
                      : 1;
                  final side = constraints.maxWidth > 1240
                      ? (constraints.maxWidth - 1240) / 2 + AppSpacing.xl
                      : AppSpacing.xl;
                  final cardWidth =
                      (constraints.maxWidth -
                          side * 2 -
                          (columns - 1) * AppSpacing.lg) /
                      columns;
                  final scale = MediaQuery.textScalerOf(
                    context,
                  ).scale(1).clamp(1.0, 2.0);
                  final extent = cardWidth * 0.75 + 92 * scale + AppSpacing.xxl;
                  return GridView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      side,
                      AppSpacing.lg,
                      side,
                      AppSpacing.xxl,
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisSpacing: AppSpacing.lg,
                      crossAxisSpacing: AppSpacing.lg,
                      mainAxisExtent: extent,
                    ),
                    itemCount: listings.length,
                    itemBuilder: (context, index) {
                      final listing = listings[index];
                      return ListingCard(
                        key: ValueKey('collection-card-${listing.id}'),
                        listing: listing,
                        onTap: () =>
                            context.push(AppRoutes.listing(listing.id)),
                        favoriteButton: ListingFavoriteButton(
                          listingId: listing.id,
                        ),
                        onEdit: showOwnerActions
                            ? () => context.push(
                                '${AppRoutes.createListing}?edit=${listing.id}',
                              )
                            : null,
                        onDelete: showOwnerActions
                            ? () => _confirmDelete(context, ref, listing)
                            : null,
                        onMarkSold:
                            showOwnerActions &&
                                listing.isSell &&
                                !listing.isSold
                            ? () => _markSold(context, ref, listing)
                            : null,
                        badge: listing.isSold || listing.isCare
                            ? ListingStatusBadge(listing: listing)
                            : null,
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _markSold(
    BuildContext context,
    WidgetRef ref,
    Listing listing,
  ) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Mark as sold?'),
        content: const Text(
          'It leaves the Sell feed for everyone and keeps a Sold badge in My '
          'listings. You can still see it here.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Not yet'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Mark sold'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    try {
      await ref
          .read(listingsRepositoryProvider)
          .markSold(ownerId: user.id, listingId: listing.id);
      ref.read(listingsRevisionProvider.notifier).bump();
      invalidateListingFeeds(ref);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Listing marked as sold.')),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Could not update the listing.'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Listing listing,
  ) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete this listing?'),
        content: const Text(
          'It disappears from the feed and from anyone who saved it. This '
          'cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep it'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    try {
      await ref
          .read(listingsRepositoryProvider)
          .delete(ownerId: user.id, listingId: listing.id);
      ref.read(listingsRevisionProvider.notifier).bump();
      invalidateListingFeeds(ref);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Listing deleted.')),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Could not delete the listing.'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }
}

enum ListingCollection { myListings, favorites }

class _CollectionSkeleton extends StatelessWidget {
  const _CollectionSkeleton();

  @override
  Widget build(BuildContext context) {
    final columns = MediaQuery.sizeOf(context).width >= 820 ? 3 : 1;
    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.xl),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: AppSpacing.lg,
        crossAxisSpacing: AppSpacing.lg,
        mainAxisExtent: 360,
      ),
      itemCount: 3,
      itemBuilder: (_, _) => const ListingCardSkeleton(),
    );
  }
}

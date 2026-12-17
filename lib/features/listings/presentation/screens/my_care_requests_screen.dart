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
import '../widgets/listing_card.dart';

/// Owner view of every care request they posted, with status and pending
/// offer counts, regardless of whether it is still in the public feed.
class MyCareRequestsScreen extends ConsumerWidget {
  const MyCareRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(myCareRequestsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('My care requests')),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(myCareRequestsProvider);
            await ref.read(myCareRequestsProvider.future);
          },
          child: async.when(
            loading: () => const _CareGridSkeleton(),
            error: (_, _) => AppErrorState(
              message:
                  'Your care requests could not be read. Nothing left this '
                  'device.',
              onRetry: () => ref.invalidate(myCareRequestsProvider),
            ),
            data: (listings) {
              if (listings.isEmpty) {
                return ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.55,
                      child: AppEmptyState(
                        icon: LucideIcons.heartHandshake,
                        title: 'No care requests yet',
                        message:
                            'Ask for help with feeding, walks or medicine and '
                            'your request will appear here with every offer.',
                        action: FilledButton.icon(
                          onPressed: () => context.push(
                            '${AppRoutes.createListing}?kind='
                            '${ListingKind.care.dbValue}',
                          ),
                          icon: const Icon(LucideIcons.plus, size: 18),
                          label: const Text('Ask for care'),
                        ),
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
                  final extent = cardWidth * 0.75 + 116 * scale + AppSpacing.xxl;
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
                        key: ValueKey('my-care-card-${listing.id}'),
                        listing: listing,
                        onTap: () =>
                            context.push(AppRoutes.listing(listing.id)),
                        badge: ListingStatusBadge(listing: listing),
                        onEdit: () => context.push(
                          '${AppRoutes.createListing}?edit=${listing.id}',
                        ),
                        onDelete: () => _confirmCancel(context, ref, listing),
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

  Future<void> _confirmCancel(
    BuildContext context,
    WidgetRef ref,
    Listing listing,
  ) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel this care request?'),
        content: const Text(
          'It disappears from the Care feed and every offer on it is removed. '
          'This cannot be undone.',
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
            child: const Text('Cancel request'),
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
        const SnackBar(content: Text('Care request cancelled.')),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Could not cancel this request.'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }
}

class _CareGridSkeleton extends StatelessWidget {
  const _CareGridSkeleton();

  @override
  Widget build(BuildContext context) {
    final columns = MediaQuery.sizeOf(context).width >= 820 ? 3 : 1;
    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.xl),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: AppSpacing.lg,
        crossAxisSpacing: AppSpacing.lg,
        mainAxisExtent: 380,
      ),
      itemCount: 3,
      itemBuilder: (_, _) => const ListingCardSkeleton(),
    );
  }
}

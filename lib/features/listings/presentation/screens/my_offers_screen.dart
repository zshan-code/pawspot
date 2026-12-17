import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../../../chat/presentation/controllers/chat_providers.dart';
import '../../domain/listing.dart';
import '../controllers/listing_providers.dart';

/// Caretaker view of every offer, grouped by Pending, Accepted and Declined.
/// Pending offers can be withdrawn without contacting the owner.
class MyOffersScreen extends ConsumerWidget {
  const MyOffersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(myOffersProvider);
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My offers'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Pending'),
              Tab(text: 'Accepted'),
              Tab(text: 'Declined'),
            ],
          ),
        ),
        body: async.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: SkeletonList(rows: 4),
          ),
          error: (_, _) => AppErrorState(
            message: 'Your offers could not be read. Nothing left this device.',
            onRetry: () => ref.invalidate(myOffersProvider),
          ),
          data: (offers) {
            return TabBarView(
              children: [
                _OfferTab(
                  offers: offers.where((item) => item.offer.isPending).toList(),
                  emptyTitle: 'No pending offers',
                  emptyMessage:
                      'When you offer to help with a care request, it waits '
                      'here until the owner decides.',
                  onWithdraw: (offer) => _withdraw(context, ref, offer),
                ),
                _OfferTab(
                  offers: offers
                      .where((item) => item.offer.isAccepted)
                      .toList(),
                  emptyTitle: 'No accepted offers yet',
                  emptyMessage:
                      'Once an owner accepts your offer, you will see their '
                      'contact details and this request here.',
                  onWithdraw: null,
                  onMessage: (item) => _message(context, ref, item),
                ),
                _OfferTab(
                  offers: offers
                      .where(
                        (item) => item.offer.status == CareOfferStatus.declined,
                      )
                      .toList(),
                  emptyTitle: 'No declined offers',
                  emptyMessage:
                      'Offers that owners pass on are kept here for your '
                      'records.',
                  onWithdraw: null,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _withdraw(
    BuildContext context,
    WidgetRef ref,
    CareOffer offer,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Withdraw this offer?'),
        content: const Text(
          'The owner will no longer see it. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep it'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Withdraw'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await ref
          .read(listingsRepositoryProvider)
          .withdrawOffer(caretakerId: offer.caretakerId, offerId: offer.id);
      ref.read(listingsRevisionProvider.notifier).bump();
      invalidateListingFeeds(ref);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Offer withdrawn.')));
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not withdraw this offer.')),
      );
    }
  }

  Future<void> _message(
    BuildContext context,
    WidgetRef ref,
    CareOfferWithListing item,
  ) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    try {
      final conversationId = await ref
          .read(chatRepositoryProvider)
          .openConversation(listingId: item.listing.id, userId: user.id);
      if (!context.mounted) return;
      context.push(AppRoutes.chat(conversationId));
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('$error'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
    }
  }
}

class _OfferTab extends StatelessWidget {
  const _OfferTab({
    required this.offers,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.onWithdraw,
    this.onMessage,
  });

  final List<CareOfferWithListing> offers;
  final String emptyTitle;
  final String emptyMessage;
  final ValueChanged<CareOffer>? onWithdraw;
  final ValueChanged<CareOfferWithListing>? onMessage;

  @override
  Widget build(BuildContext context) {
    if (offers.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.45,
            child: AppEmptyState(
              icon: LucideIcons.handHeart,
              title: emptyTitle,
              message: emptyMessage,
              compact: true,
            ),
          ),
        ],
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.xxl,
      ),
      itemCount: offers.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) {
        final item = offers[index];
        return _OfferCard(
          item: item,
          onWithdraw: onWithdraw == null ? null : () => onWithdraw!(item.offer),
          onMessage: onMessage == null ? null : () => onMessage!(item),
        );
      },
    );
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard({required this.item, this.onWithdraw, this.onMessage});

  final CareOfferWithListing item;
  final VoidCallback? onWithdraw;
  final VoidCallback? onMessage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final offer = item.offer;
    final listing = item.listing;
    final created = DateFormat('d MMM yyyy').format(offer.createdAt);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push(AppRoutes.listing(listing.id)),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      listing.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _OfferStatusPill(status: offer.status),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${listing.city} · ${listing.careDateLabel}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                offer.message,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _Meta(icon: LucideIcons.wallet, label: offer.priceLabel),
                  _Meta(icon: LucideIcons.calendarDays, label: created),
                  _Meta(icon: LucideIcons.userRound, label: listing.ownerName),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      offer.status == CareOfferStatus.accepted
                          ? 'Owner · ${listing.ownerPhone}'
                          : 'Sent ${DateFormat('d MMM').format(offer.createdAt)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  if (onWithdraw != null)
                    TextButton(
                      key: Key('withdraw-offer-${offer.id}'),
                      onPressed: onWithdraw,
                      child: const Text('Withdraw'),
                    ),
                  if (offer.status == CareOfferStatus.accepted)
                    TextButton.icon(
                      key: Key('message-owner-${offer.id}'),
                      onPressed: onMessage,
                      icon: const Icon(LucideIcons.messageCircle, size: 16),
                      label: const Text('Message'),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OfferStatusPill extends StatelessWidget {
  const _OfferStatusPill({required this.status});

  final CareOfferStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (background, foreground) = switch (status) {
      CareOfferStatus.pending => (
        theme.colorScheme.secondaryContainer,
        theme.colorScheme.onSecondaryContainer,
      ),
      CareOfferStatus.accepted => (
        theme.colorScheme.primaryContainer,
        theme.colorScheme.onPrimaryContainer,
      ),
      CareOfferStatus.declined => (
        theme.colorScheme.errorContainer,
        theme.colorScheme.onErrorContainer,
      ),
      CareOfferStatus.withdrawn => (
        theme.colorScheme.surfaceContainerHighest,
        theme.colorScheme.onSurfaceVariant,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs + 1,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pillBorder,
      ),
      child: Text(
        status.label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(width: AppSpacing.xs),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

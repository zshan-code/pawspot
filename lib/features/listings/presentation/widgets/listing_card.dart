import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/media_image.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../domain/listing.dart';

/// The one listing tile used by Home, Sell, Care, My listings and Favourites.
/// Pure presentation; the favourite button is passed in by the screen.
class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.listing,
    this.onTap,
    this.favoriteButton,
    this.onEdit,
    this.onDelete,
    this.onMarkSold,
    this.showOwner = true,
    this.badge,
  });

  final Listing listing;
  final VoidCallback? onTap;
  final Widget? favoriteButton;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onMarkSold;
  final bool showOwner;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasMenu =
        onEdit != null || onDelete != null || onMarkSold != null;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'listing-cover-${listing.id}',
                    child: AppImage(
                      path: listing.coverPath,
                      borderRadius: BorderRadius.zero,
                      fallbackSize: 34,
                      cacheWidth: 720,
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.sm,
                    left: AppSpacing.sm,
                    child: badge ?? ListingKindBadge(kind: listing.kind),
                  ),
                  if (favoriteButton != null)
                    Positioned(
                      top: AppSpacing.xs,
                      right: AppSpacing.xs,
                      child: favoriteButton!,
                    ),
                  if (listing.kind == ListingKind.care)
                    Positioned(
                      left: AppSpacing.sm,
                      bottom: AppSpacing.sm,
                      child: _CareDates(listing: listing),
                    ),
                  if (listing.video case final video?)
                    Positioned(
                      right: AppSpacing.sm,
                      bottom: AppSpacing.sm,
                      child: _VideoBadge(duration: video.durationLabel),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md + 2,
                AppSpacing.md,
                AppSpacing.md + 2,
                AppSpacing.md + 2,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    listing.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    listing.quickFacts,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          listing.priceLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (hasMenu)
                        SizedBox(
                          height: 30,
                          width: 30,
                          child: PopupMenuButton<String>(
                            tooltip: 'Listing actions',
                            padding: EdgeInsets.zero,
                            iconSize: 18,
                            icon: const Icon(LucideIcons.ellipsis),
                            onSelected: (value) {
                              if (value == 'edit') onEdit?.call();
                              if (value == 'sold') onMarkSold?.call();
                              if (value == 'delete') onDelete?.call();
                            },
                            itemBuilder: (context) => [
                              if (onEdit != null)
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Text('Edit listing'),
                                ),
                              if (onMarkSold != null)
                                const PopupMenuItem(
                                  value: 'sold',
                                  child: Text('Mark as sold'),
                                ),
                              if (onDelete != null)
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Text(
                                    listing.isCare
                                        ? 'Cancel request'
                                        : 'Delete listing',
                                  ),
                                ),
                            ],
                          ),
                        )
                      else if (showOwner)
                        Flexible(
                          child: Text(
                            'by ${listing.ownerName}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (listing.isCare && listing.offerCount > 0) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Icon(
                          LucideIcons.handHeart,
                          size: 13,
                          color: theme.colorScheme.tertiary,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          '${listing.offerCount} '
                          '${listing.offerCount == 1 ? 'offer' : 'offers'}',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.tertiary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ListingKindBadge extends StatelessWidget {
  const ListingKindBadge({super.key, required this.kind});

  final ListingKind kind;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCare = kind == ListingKind.care;
    final background = isCare
        ? theme.colorScheme.tertiaryContainer
        : theme.colorScheme.primaryContainer;
    final foreground = isCare
        ? theme.colorScheme.onTertiaryContainer
        : theme.colorScheme.onPrimaryContainer;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs + 1,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pillBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isCare ? LucideIcons.heartHandshake : LucideIcons.tag,
            size: 12,
            color: foreground,
          ),
          const SizedBox(width: AppSpacing.xs + 1),
          Text(
            kind.label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Small pill that tells an owner (or a caretaker) where a listing stands.
class ListingStatusBadge extends StatelessWidget {
  const ListingStatusBadge({super.key, required this.listing});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (label, background, foreground) = switch (listing.careStatus) {
      CareStatus.open => (
        listing.statusLabel,
        theme.colorScheme.secondaryContainer,
        theme.colorScheme.onSecondaryContainer,
      ),
      CareStatus.assigned => (
        listing.statusLabel,
        theme.colorScheme.primaryContainer,
        theme.colorScheme.onPrimaryContainer,
      ),
      CareStatus.completed => (
        listing.statusLabel,
        theme.colorScheme.surfaceContainerHighest,
        theme.colorScheme.onSurfaceVariant,
      ),
      CareStatus.expired => (
        listing.statusLabel,
        theme.colorScheme.errorContainer,
        theme.colorScheme.onErrorContainer,
      ),
    };
    if (listing.isSold) {
      return _StatusPill(
        label: 'Sold',
        background: theme.colorScheme.primaryContainer,
        foreground: theme.colorScheme.onPrimaryContainer,
      );
    }
    if (!listing.isCare) {
      return _StatusPill(
        label: listing.statusLabel,
        background: background,
        foreground: foreground,
      );
    }
    return _StatusPill(
      label: label,
      background: background,
      foreground: foreground,
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs + 1,
      ),
      decoration: BoxDecoration(color: background, borderRadius: AppRadius.pillBorder),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _VideoBadge extends StatelessWidget {
  const _VideoBadge({required this.duration});

  final String duration;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.72),
        borderRadius: AppRadius.pillBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(LucideIcons.play, size: 12, color: Colors.white),
          const SizedBox(width: AppSpacing.xs),
          Text(
            duration,
            style: theme.textTheme.labelSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CareDates extends StatelessWidget {
  const _CareDates({required this.listing});

  final Listing listing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.92),
        borderRadius: AppRadius.pillBorder,
      ),
      child: Text(
        listing.careDateLabel,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Loading twin with the same proportions as [ListingCard].
class ListingCardSkeleton extends StatelessWidget {
  const ListingCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AspectRatio(
            aspectRatio: 4 / 3,
            child: SkeletonBox(height: double.infinity, radius: 0),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SkeletonBox(width: 180, height: 14),
                const SizedBox(height: AppSpacing.sm),
                const SkeletonBox(width: 130, height: 10),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SkeletonBox(width: 80, height: 12),
                    Container(
                      width: 40,
                      height: 10,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHigh,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

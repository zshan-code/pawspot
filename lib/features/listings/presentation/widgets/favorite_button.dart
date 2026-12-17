import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/listings_repository.dart';
import '../controllers/listing_providers.dart';

/// The heart used on cards and the detail hero. Optimistic through
/// [favoriteIdsProvider], with a friendly error if the local write fails.
class ListingFavoriteButton extends ConsumerWidget {
  const ListingFavoriteButton({
    super.key,
    required this.listingId,
    this.background = true,
  });

  final int listingId;
  final bool background;

  Future<void> _toggle(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(favoriteIdsProvider.notifier).toggle(listingId);
    } on ListingFailure catch (error) {
      if (!context.mounted) return;
      _showMessage(context, error.message);
    } catch (_) {
      if (!context.mounted) return;
      _showMessage(context, 'Could not update favourites just now.');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final favourites = ref.watch(favoriteIdsProvider);
    final isFavorite = favourites.value?.contains(listingId) ?? false;
    final disabled = favourites.isLoading;

    return IconButton(
      key: Key('favorite-$listingId'),
      tooltip: isFavorite ? 'Remove from favourites' : 'Save to favourites',
      onPressed: disabled ? null : () => _toggle(context, ref),
      style: IconButton.styleFrom(
        minimumSize: const Size(40, 40),
        backgroundColor: background
            ? theme.colorScheme.surface.withValues(alpha: 0.92)
            : Colors.transparent,
        foregroundColor: isFavorite
            ? theme.colorScheme.primary
            : theme.colorScheme.onSurfaceVariant,
        side: background
            ? BorderSide(color: theme.colorScheme.outlineVariant)
            : null,
      ),
      icon: Icon(
        isFavorite ? LucideIcons.heart : LucideIcons.heart,
        size: 19,
        color: isFavorite
            ? theme.colorScheme.primary
            : theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

/// Wider favourite action for the detail bottom bar.
class ListingFavoriteAction extends ConsumerWidget {
  const ListingFavoriteAction({super.key, required this.listingId});

  final int listingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favourites = ref.watch(favoriteIdsProvider);
    final isFavorite = favourites.value?.contains(listingId) ?? false;
    return OutlinedButton.icon(
      onPressed: favourites.isLoading
          ? null
          : () async {
              try {
                await ref.read(favoriteIdsProvider.notifier).toggle(listingId);
              } on ListingFailure catch (error) {
                if (!context.mounted) return;
                _showMessage(context, error.message);
              } catch (_) {
                if (!context.mounted) return;
                _showMessage(context, 'Could not update favourites just now.');
              }
            },
      icon: Icon(
        isFavorite ? LucideIcons.heart : LucideIcons.heart,
        size: 18,
        color: isFavorite ? Theme.of(context).colorScheme.primary : null,
      ),
      label: Text(isFavorite ? 'Saved' : 'Save'),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      ),
    );
  }
}

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

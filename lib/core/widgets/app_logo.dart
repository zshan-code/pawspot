import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'media_image.dart';

/// A small paw mark used in the splash, login header and about screen.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 48, this.showWordmark = true});

  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mark = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(size * 0.3),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      alignment: Alignment.center,
      child: Icon(
        LucideIcons.pawPrint,
        size: size * 0.52,
        color: theme.colorScheme.onPrimaryContainer,
      ),
    );

    if (!showWordmark) return mark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(width: AppSpacing.md),
        Flexible(
          child: Text(
            'Pawspot',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}

/// Initials-first avatar. Swaps to a local file when one exists.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.initials,
    this.imagePath,
    this.size = 44,
    this.border = true,
  });

  final String initials;
  final String? imagePath;
  final double size;
  final bool border;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final path = imagePath;
    final provider = path == null ? null : imageProviderForPath(path);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: theme.colorScheme.surfaceContainerHigh,
        border: border
            ? Border.all(color: theme.colorScheme.outlineVariant)
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: provider != null
          ? Image(
              image: ResizeImage.resizeIfNeeded(
                (size * 3).round(),
                null,
                provider,
              ),
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  _Initials(initials: initials, size: size, theme: theme),
            )
          : _Initials(initials: initials, size: size, theme: theme),
    );
  }
}

class _Initials extends StatelessWidget {
  const _Initials({
    required this.initials,
    required this.size,
    required this.theme,
  });

  final String initials;
  final double size;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        initials,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontSize: size * 0.32,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

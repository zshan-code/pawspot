import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'local_image.dart';

/// Resolves bundled assets and native file paths through one seam. Web gets
/// asset images normally and falls back for raw file paths it cannot read.
ImageProvider<Object>? imageProviderForPath(String? path) {
  final clean = path?.trim() ?? '';
  if (clean.isEmpty) return null;
  if (clean.startsWith('assets/')) return AssetImage(clean);
  return localImageProvider(clean);
}

/// A cover image with a calm paw fallback. Used by listing cards, the detail
/// hero and the create wizard preview. Pass [cacheWidth] or [cacheHeight] for
/// small thumbnails so the full photo is never decoded into memory.
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.path,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.borderRadius = AppRadius.card,
    this.fallbackIcon = LucideIcons.pawPrint,
    this.fallbackSize = 28,
    this.cacheWidth,
    this.cacheHeight,
  });

  final String? path;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final IconData fallbackIcon;
  final double fallbackSize;
  final int? cacheWidth;
  final int? cacheHeight;

  @override
  Widget build(BuildContext context) {
    final provider = imageProviderForPath(path);
    final sized = provider == null
        ? null
        : (cacheWidth != null || cacheHeight != null)
        ? ResizeImage(
            provider,
            width: cacheWidth,
            height: cacheHeight,
            policy: ResizeImagePolicy.fit,
          )
        : provider;

    final child = sized == null
        ? _Fallback(size: fallbackSize, icon: fallbackIcon)
        : Image(
            image: sized,
            width: width,
            height: height,
            fit: fit,
            gaplessPlayback: true,
            errorBuilder: (_, _, _) =>
                _Fallback(size: fallbackSize, icon: fallbackIcon),
          );

    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(width: width, height: height, child: child),
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({required this.size, required this.icon});

  final double size;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ColoredBox(
      color: theme.colorScheme.surfaceContainerHigh,
      child: Center(
        child: Icon(
          icon,
          size: size,
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

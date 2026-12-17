import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/media_image.dart';

/// The detail-page photo gallery: a swipeable cover with an indicator, a tap
/// target for the full-screen pinch-to-zoom viewer, and a Hero on the first
/// photo so the card cover flows into the detail page.
class ListingPhotoGallery extends StatefulWidget {
  const ListingPhotoGallery({
    super.key,
    required this.listingId,
    required this.paths,
    this.coverPath,
  });

  final int listingId;
  final List<String> paths;
  final String? coverPath;

  @override
  State<ListingPhotoGallery> createState() => _ListingPhotoGalleryState();
}

class _ListingPhotoGalleryState extends State<ListingPhotoGallery> {
  final PageController _controller = PageController();
  int _index = 0;

  List<String> get _photos {
    final paths = widget.paths.where((path) => path.trim().isNotEmpty).toList();
    if (paths.isNotEmpty) return paths;
    final cover = widget.coverPath?.trim() ?? '';
    return cover.isEmpty ? const [] : [cover];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openViewer(int index) {
    final photos = _photos;
    if (photos.isEmpty) return;
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        barrierColor: Colors.black,
        pageBuilder: (_, _, _) =>
            PhotoGalleryViewer(paths: photos, initialIndex: index),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final photos = _photos;
    if (photos.isEmpty) {
      return const AppImage(
        path: null,
        borderRadius: BorderRadius.zero,
        fallbackSize: 56,
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          controller: _controller,
          itemCount: photos.length,
          onPageChanged: (index) => setState(() => _index = index),
          itemBuilder: (context, index) {
            final image = AppImage(
              path: photos[index],
              borderRadius: BorderRadius.zero,
              fallbackSize: 56,
              cacheWidth: 1400,
            );
            return GestureDetector(
              onTap: () => _openViewer(index),
              child: index == 0
                  ? Hero(tag: 'listing-cover-${widget.listingId}', child: image)
                  : image,
            );
          },
        ),
        const IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x33000000), Color(0x00000000)],
              ),
            ),
          ),
        ),
        if (photos.length > 1) ...[
          Positioned(
            right: AppSpacing.lg,
            bottom: AppSpacing.lg,
            child: _Counter(current: _index + 1, total: photos.length),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: AppSpacing.lg + 2,
            child: IgnorePointer(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var index = 0; index < photos.length; index++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xxs + 1,
                      ),
                      width: index == _index ? 18 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: index == _index
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Counter extends StatelessWidget {
  const _Counter({required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 1,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: AppRadius.pillBorder,
      ),
      child: Text(
        '$current / $total',
        style: theme.textTheme.labelSmall?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Full-screen viewer with pinch-to-zoom and a close button. Kept deliberately
/// simple: swipe between photos, pinch or double-tap-free zoom.
class PhotoGalleryViewer extends StatefulWidget {
  const PhotoGalleryViewer({
    super.key,
    required this.paths,
    this.initialIndex = 0,
  });

  final List<String> paths;
  final int initialIndex;

  @override
  State<PhotoGalleryViewer> createState() => _PhotoGalleryViewerState();
}

class _PhotoGalleryViewerState extends State<PhotoGalleryViewer> {
  late final PageController _controller;
  final TransformationController _transformation = TransformationController();
  late int _index;
  bool _zoomed = false;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, widget.paths.length - 1);
    _controller = PageController(initialPage: _index);
    _transformation.addListener(_onTransformChanged);
  }

  void _onTransformChanged() {
    final zoomed = _transformation.value.getMaxScaleOnAxis() > 1.01;
    if (zoomed != _zoomed && mounted) setState(() => _zoomed = zoomed);
  }

  void _selectPage(int index) {
    if (index == _index) return;
    _transformation.value = Matrix4.identity();
    setState(() {
      _index = index;
      _zoomed = false;
    });
  }

  @override
  void dispose() {
    _transformation
      ..removeListener(_onTransformChanged)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              physics: _zoomed
                  ? const NeverScrollableScrollPhysics()
                  : const PageScrollPhysics(),
              itemCount: widget.paths.length,
              onPageChanged: _selectPage,
              itemBuilder: (context, index) => InteractiveViewer(
                transformationController: _transformation,
                panEnabled: _zoomed,
                minScale: 1,
                maxScale: 4,
                child: SizedBox.expand(
                  child: AppImage(
                    path: widget.paths[index],
                    fit: BoxFit.contain,
                    borderRadius: BorderRadius.zero,
                    fallbackSize: 60,
                  ),
                ),
              ),
            ),
            Positioned(
              top: AppSpacing.sm,
              left: AppSpacing.sm,
              child: IconButton(
                tooltip: 'Close photo',
                onPressed: () => Navigator.of(context).pop(),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.45),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(LucideIcons.x, size: 20),
              ),
            ),
            if (widget.paths.length > 1)
              Positioned(
                top: AppSpacing.md,
                right: AppSpacing.lg,
                child: Text(
                  '${_index + 1} / ${widget.paths.length}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

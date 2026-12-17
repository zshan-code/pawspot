import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../../../../core/media/video_controller.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/media_image.dart';
import '../../domain/listing.dart';

/// Minimal, app-themed video controls. Initialises when the detail page opens,
/// stays paused until the person taps play, and disposes with the route.
class ListingVideoPlayer extends StatefulWidget {
  const ListingVideoPlayer({super.key, required this.video});

  final ListingVideo video;

  @override
  State<ListingVideoPlayer> createState() => ListingVideoPlayerState();
}

class ListingVideoPlayerState extends State<ListingVideoPlayer>
    with WidgetsBindingObserver {
  VideoPlayerController? _controller;
  bool _initialized = false;
  bool _started = false;
  bool _failed = false;
  bool _controlsVisible = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      final controller = createVideoController(widget.video.path);
      _controller = controller;
      await controller.initialize();
      await controller.setLooping(false);
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() => _initialized = true);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  void didUpdateWidget(ListingVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.video.path != widget.video.path) {
      _controller?.dispose();
      _controller = null;
      setState(() {
        _initialized = false;
        _started = false;
        _failed = false;
      });
      _initialize();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) pause();
  }

  /// Called by the detail page when the player scrolls out of view.
  void pause() {
    final controller = _controller;
    if (controller == null) return;
    controller.pause();
    if (mounted) setState(() => _controlsVisible = true);
  }

  Future<void> _togglePlay() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return;
    if (controller.value.isPlaying) {
      await controller.pause();
      if (mounted) setState(() => _controlsVisible = true);
    } else {
      await controller.play();
      if (mounted) {
        setState(() {
          _started = true;
          _controlsVisible = true;
        });
      }
    }
  }

  Future<void> _toggleMute() async {
    final controller = _controller;
    if (controller == null) return;
    await controller.setVolume(controller.value.volume == 0 ? 1 : 0);
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final controller = _controller;
    final thumbnail = widget.video.hasThumbnail
        ? widget.video.thumbnailPath
        : widget.video.path;

    return ClipRRect(
      borderRadius: AppRadius.card,
      child: ColoredBox(
        color: Colors.black,
        child: AspectRatio(
          aspectRatio: _initialized && controller != null
              ? controller.value.aspectRatio
              : 16 / 9,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (_initialized && controller != null)
                GestureDetector(
                  onTap: () =>
                      setState(() => _controlsVisible = !_controlsVisible),
                  child: VideoPlayer(controller),
                )
              else
                AppImage(
                  path: widget.video.hasThumbnail ? thumbnail : null,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.zero,
                  fallbackIcon: LucideIcons.video,
                  fallbackSize: 32,
                  cacheWidth: 900,
                ),
              if (!_initialized && !_failed)
                const Center(
                  child: SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.4,
                      color: Colors.white,
                    ),
                  ),
                ),
              if (_failed)
                _Message(
                  icon: LucideIcons.circleAlert,
                  text: 'This video could not be played.',
                ),
              if (!_failed && (!_started || !_isPlaying(controller)))
                IgnorePointer(
                  ignoring: !_initialized,
                  child: Center(
                    child: _PlayButton(
                      enabled: _initialized,
                      onPressed: _initialized ? _togglePlay : null,
                      label: _started ? 'Resume video' : 'Play video',
                    ),
                  ),
                ),
              if (_initialized && controller != null)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: AnimatedOpacity(
                    opacity: _controlsVisible || !_isPlaying(controller)
                        ? 1
                        : 0,
                    duration: const Duration(milliseconds: 180),
                    child: _Controls(
                      controller: controller,
                      onTogglePlay: _togglePlay,
                      onToggleMute: _toggleMute,
                    ),
                  ),
                ),
              Positioned(
                left: AppSpacing.sm,
                top: AppSpacing.sm,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xxs + 1,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: AppRadius.pillBorder,
                  ),
                  child: Text(
                    widget.video.durationLabel,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _isPlaying(VideoPlayerController? controller) {
    return controller?.value.isPlaying ?? false;
  }
}

class _PlayButton extends StatelessWidget {
  const _PlayButton({
    required this.enabled,
    required this.onPressed,
    required this.label,
  });

  final bool enabled;
  final VoidCallback? onPressed;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: IconButton.filled(
        onPressed: onPressed,
        style: IconButton.styleFrom(
          backgroundColor: Colors.black.withValues(alpha: 0.55),
          foregroundColor: Colors.white,
          minimumSize: const Size(56, 56),
        ),
        icon: const Icon(LucideIcons.play, size: 26),
      ),
    );
  }
}

class _Controls extends StatelessWidget {
  const _Controls({
    required this.controller,
    required this.onTogglePlay,
    required this.onToggleMute,
  });

  final VideoPlayerController controller;
  final VoidCallback onTogglePlay;
  final VoidCallback onToggleMute;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final duration = value.duration;
        final position = value.position > duration ? duration : value.position;
        final max = duration.inMilliseconds
            .toDouble()
            .clamp(1, double.infinity)
            .toDouble();
        final current = position.inMilliseconds
            .toDouble()
            .clamp(0, max)
            .toDouble();
        return Container(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.sm,
            AppSpacing.xs,
            AppSpacing.sm,
            AppSpacing.xs,
          ),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x00000000), Color(0xB3000000)],
            ),
          ),
          child: Row(
            children: [
              IconButton(
                tooltip: value.isPlaying ? 'Pause video' : 'Play video',
                onPressed: onTogglePlay,
                color: Colors.white,
                icon: Icon(
                  value.isPlaying ? LucideIcons.pause : LucideIcons.play,
                  size: 20,
                ),
              ),
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 2.5,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 5,
                    ),
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 12,
                    ),
                  ),
                  child: Slider(
                    value: current,
                    max: max,
                    onChanged: (milliseconds) => controller.seekTo(
                      Duration(milliseconds: milliseconds.round()),
                    ),
                  ),
                ),
              ),
              Text(
                '${_format(position)} / ${_format(duration)}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              IconButton(
                tooltip: value.volume == 0 ? 'Unmute video' : 'Mute video',
                onPressed: onToggleMute,
                color: Colors.white,
                icon: Icon(
                  value.volume == 0 ? LucideIcons.volumeX : LucideIcons.volume2,
                  size: 18,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static String _format(Duration duration) {
    final seconds = duration.inSeconds;
    final minutes = seconds ~/ 60;
    final rest = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$rest';
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ColoredBox(
      color: Colors.black.withValues(alpha: 0.55),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 28, color: Colors.white),
            const SizedBox(height: AppSpacing.sm),
            Text(
              text,
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

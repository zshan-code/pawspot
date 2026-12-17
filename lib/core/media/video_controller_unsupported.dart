import 'package:video_player/video_player.dart';

/// Unsupported platforms cannot play video, but listing pages still render.
VideoPlayerController createVideoController(String path) {
  throw UnsupportedError('Video playback is not supported on this platform.');
}

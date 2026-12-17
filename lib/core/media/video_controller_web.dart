import 'package:video_player/video_player.dart';

import 'media_paths.dart';

/// Chrome plays bundled assets and browser object URLs directly.
VideoPlayerController createVideoController(String path) {
  if (isBundledAsset(path)) return VideoPlayerController.asset(path);
  return VideoPlayerController.networkUrl(Uri.parse(resolveMediaPath(path)));
}

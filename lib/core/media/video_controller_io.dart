import 'dart:io';

import 'package:video_player/video_player.dart';

import 'media_paths.dart';

/// Bundled demos play from assets; picked clips play from the documents
/// directory.
VideoPlayerController createVideoController(String path) {
  if (isBundledAsset(path)) return VideoPlayerController.asset(path);
  return VideoPlayerController.file(File(resolveMediaPath(path)));
}

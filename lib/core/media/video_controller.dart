/// Creates a `video_player` controller without importing `dart:io` on web.
library;

export 'video_controller_unsupported.dart'
    if (dart.library.io) 'video_controller_io.dart'
    if (dart.library.js_interop) 'video_controller_web.dart';

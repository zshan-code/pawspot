/// Resolves the native media root without importing `dart:io` on web.
library;

export 'media_root_unsupported.dart'
    if (dart.library.io) 'media_root_io.dart'
    if (dart.library.js_interop) 'media_root_web.dart';

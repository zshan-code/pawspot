/// Resolves a locally stored image path without importing `dart:io` on web.
library;

export 'local_image_unsupported.dart'
    if (dart.library.io) 'local_image_io.dart'
    if (dart.library.js_interop) 'local_image_web.dart';

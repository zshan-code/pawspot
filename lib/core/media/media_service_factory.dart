/// Picks the right media implementation at compile time. Native builds import
/// `dart:io` and the compression plugins; web never does.
library;

export 'media_service_unsupported.dart'
    if (dart.library.io) 'media_service_native.dart'
    if (dart.library.js_interop) 'media_service_web.dart';

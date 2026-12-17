/// Opens the app database on the platform the app was compiled for.
///
/// Native builds (Android, iOS, Windows, macOS, Linux) use the native SQLite
/// implementation. Web builds use drift's WebAssembly worker. Keeping this in
/// a conditional export means mobile never loads any web-only code.
library;

export 'unsupported.dart'
    if (dart.library.js_interop) 'web.dart'
    if (dart.library.ffi) 'native.dart';

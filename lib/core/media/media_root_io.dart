import 'package:path_provider/path_provider.dart';

import 'media_paths.dart';

/// Native builds resolve relative media paths against the app documents
/// directory. Failure is non-fatal: bundled demo media still loads.
Future<void> initializeMediaRoot() async {
  try {
    final directory = await getApplicationDocumentsDirectory();
    mediaDocumentsRoot = directory.path;
  } catch (_) {
    mediaDocumentsRoot = null;
  }
}

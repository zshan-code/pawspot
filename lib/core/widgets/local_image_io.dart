import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../media/media_paths.dart';

/// Native builds can read files copied into the app documents directory.
ImageProvider<Object>? localImageProvider(String path) {
  if (path.isEmpty) return null;
  final file = File(resolveMediaPath(path));
  if (!file.existsSync()) return null;
  return FileImage(file);
}

import 'package:material_ui/material_ui.dart';

/// The Chrome preview shows bundled assets normally. Picked photos arrive as
/// browser object URLs, which the engine can load over the network provider.
ImageProvider<Object>? localImageProvider(String path) {
  if (path.startsWith('blob:') ||
      path.startsWith('data:') ||
      path.startsWith('http://') ||
      path.startsWith('https://')) {
    return NetworkImage(path);
  }
  return null;
}

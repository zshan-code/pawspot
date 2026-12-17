import 'package:path/path.dart' as p;

/// The app documents directory on native builds, set once during bootstrap.
/// Web keeps this null and stores browser object URLs instead.
String? mediaDocumentsRoot;

/// Paths inside `assets/` are bundled with the app and never copied.
bool isBundledAsset(String path) => path.startsWith('assets/');

/// Browser object URLs and remote URLs are already absolute.
bool isRemotePath(String path) {
  return path.startsWith('blob:') ||
      path.startsWith('data:') ||
      path.startsWith('http://') ||
      path.startsWith('https://');
}

/// Turns a path stored in the database into something the platform can read.
///
/// Listing media is stored relative to the documents directory (for example
/// `media/photos/pet.jpg`) so the same row keeps working if the app sandbox
/// moves. Bundled assets, absolute paths and browser URLs pass through.
String resolveMediaPath(String path) {
  final clean = path.trim();
  if (clean.isEmpty || isBundledAsset(clean) || isRemotePath(clean)) {
    return clean;
  }
  if (p.isAbsolute(clean)) return clean;
  final root = mediaDocumentsRoot;
  if (root == null || root.isEmpty) return clean;
  return p.join(root, clean);
}

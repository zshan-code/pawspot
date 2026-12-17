import 'package:image_picker/image_picker.dart';

import 'media_service.dart';

/// Chrome preview implementation. The browser gives back object URLs, so no
/// file is copied and no native compression plugin is touched. A reload loses
/// freshly picked media, which is acceptable for the UI preview.
MediaService createMediaService() => WebMediaService();

class WebMediaService implements MediaService {
  WebMediaService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  @override
  bool get supportsVideoProcessing => false;

  @override
  Future<List<String>> pickAndStorePhotos({
    required MediaSource source,
    required int limit,
  }) async {
    if (limit <= 0) return const [];
    try {
      if (source == MediaSource.camera) {
        final file = await _picker.pickImage(source: ImageSource.camera);
        return file == null ? const [] : [file.path];
      }
      final files = await _picker.pickMultiImage(limit: limit);
      return files.take(limit).map((file) => file.path).toList();
    } catch (_) {
      throw const MediaFailure(
        'This browser could not open the photo picker. Try again or use the '
        'mobile app for the full experience.',
      );
    }
  }

  @override
  Future<StoredVideo?> pickAndStoreVideo({required MediaSource source}) async {
    try {
      final file = await _picker.pickVideo(
        source: source == MediaSource.camera
            ? ImageSource.camera
            : ImageSource.gallery,
      );
      if (file == null) return null;
      final size = await file.length();
      final sizeProblem = MediaValidators.videoSize(size);
      if (sizeProblem != null) throw MediaFailure(sizeProblem);
      return StoredVideo(
        path: file.path,
        thumbnailPath: '',
        duration: Duration.zero,
        sizeBytes: size,
      );
    } on MediaFailure {
      rethrow;
    } catch (_) {
      throw const MediaFailure(
        'This browser could not open the video picker. Try again or use the '
        'mobile app for the full experience.',
      );
    }
  }

  @override
  Future<void> deleteFiles(Iterable<String> paths) async {
    // Object URLs are owned by the browser and released when the page closes.
  }
}

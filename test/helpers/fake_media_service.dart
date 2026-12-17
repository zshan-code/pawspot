import 'package:pawspot/core/media/media_service.dart';

/// A deterministic media seam for widget tests. It never touches the camera,
/// filesystem or compression plugins.
class FakeMediaService implements MediaService {
  FakeMediaService({
    this.photos = const [],
    this.video,
    this.supportsVideoProcessing = true,
  });

  final List<String> photos;
  final StoredVideo? video;

  @override
  final bool supportsVideoProcessing;

  final List<String> deleted = [];
  int photoPicks = 0;
  int videoPicks = 0;

  @override
  Future<List<String>> pickAndStorePhotos({
    required MediaSource source,
    required int limit,
  }) async {
    photoPicks++;
    return photos.take(limit).toList();
  }

  @override
  Future<StoredVideo?> pickAndStoreVideo({required MediaSource source}) async {
    videoPicks++;
    return video;
  }

  @override
  Future<void> deleteFiles(Iterable<String> paths) async {
    deleted.addAll(paths);
  }
}

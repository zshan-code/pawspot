import 'dart:async';

import '../constants/app_constants.dart';

/// Where the person wants to get a photo or video from.
enum MediaSource { camera, gallery }

/// A video that has been validated, compressed where possible, and copied into
/// local storage. [path] and [thumbnailPath] are stored in the database.
class StoredVideo {
  const StoredVideo({
    required this.path,
    required this.thumbnailPath,
    required this.duration,
    required this.sizeBytes,
  });

  final String path;
  final String thumbnailPath;
  final Duration duration;
  final int sizeBytes;
}

/// A recoverable media problem with a message safe to show in the UI.
class MediaFailure implements Exception {
  const MediaFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

/// The seam between the listing UI and the camera, gallery, compression and
/// filesystem plugins. Tests use a fake implementation; web uses a guarded
/// preview implementation that never touches `dart:io`.
abstract class MediaService {
  /// False on the Chrome preview, where duration metadata and compression are
  /// unavailable. The UI uses this to relax video checks.
  bool get supportsVideoProcessing;

  /// Picks up to [limit] photos, compresses them, and returns relative paths.
  /// Camera picks one photo; gallery may pick several.
  Future<List<String>> pickAndStorePhotos({
    required MediaSource source,
    required int limit,
  });

  /// Picks one video and returns it with a thumbnail and metadata. Returns
  /// `null` when the person cancels. Throws [MediaFailure] for videos that are
  /// too long or too large.
  Future<StoredVideo?> pickAndStoreVideo({required MediaSource source});

  /// Removes locally stored files. Bundled assets and browser URLs are left
  /// alone.
  Future<void> deleteFiles(Iterable<String> paths);
}

/// Safe default for tests and platforms without media support.
class NoopMediaService implements MediaService {
  const NoopMediaService();

  @override
  bool get supportsVideoProcessing => false;

  @override
  Future<List<String>> pickAndStorePhotos({
    required MediaSource source,
    required int limit,
  }) async => const [];

  @override
  Future<StoredVideo?> pickAndStoreVideo({required MediaSource source}) async =>
      null;

  @override
  Future<void> deleteFiles(Iterable<String> paths) async {}
}

/// Pure rules shared by the picker, the form and the repository.
abstract final class MediaValidators {
  static String? photoCount(int count) {
    if (count < 1) return 'Add at least one photo.';
    if (count > AppConstants.maxPhotosPerListing) {
      return 'Add up to ${AppConstants.maxPhotosPerListing} photos.';
    }
    return null;
  }

  static String? videoDuration(Duration duration) {
    if (duration <= Duration.zero) {
      return 'That video could not be read. Try a different clip.';
    }
    if (duration > AppConstants.maxVideoDuration) {
      return 'Videos can be up to 20 seconds. Trim this clip and try again.';
    }
    return null;
  }

  static String? videoSize(int bytes) {
    if (bytes <= 0) {
      return 'That video could not be read. Try a different clip.';
    }
    if (bytes > AppConstants.maxVideoBytes) {
      return 'That video is over 25 MB. Choose a smaller clip and try again.';
    }
    return null;
  }
}

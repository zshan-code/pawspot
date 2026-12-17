import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:video_compress/video_compress.dart';

import '../constants/app_constants.dart';
import 'media_paths.dart';
import 'media_service.dart';

/// Native implementation: camera and gallery picks are resized, compressed on
/// the platform's background thread, copied into the app documents directory,
/// and stored as paths relative to that directory.
MediaService createMediaService() => NativeMediaService();

class NativeMediaService implements MediaService {
  NativeMediaService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;
  int _sequence = 0;

  @override
  bool get supportsVideoProcessing => true;

  @override
  Future<List<String>> pickAndStorePhotos({
    required MediaSource source,
    required int limit,
  }) async {
    if (limit <= 0) return const [];

    try {
      final files = source == MediaSource.camera
          ? [
              if (await _picker.pickImage(
                    source: ImageSource.camera,
                    maxWidth: 1280,
                    maxHeight: 1280,
                    imageQuality: 95,
                  )
                  case final XFile picked)
                picked,
            ]
          : await _picker.pickMultiImage(
              maxWidth: 1280,
              maxHeight: 1280,
              imageQuality: 95,
              limit: limit,
            );

      if (files.isEmpty) return const [];

      final paths = <String>[];
      for (final file in files.take(limit)) {
        paths.add(await _storePhoto(file));
      }
      return paths;
    } on MediaFailure {
      rethrow;
    } catch (_) {
      throw const MediaFailure(
        'Could not add those photos. Check camera and photo permissions, then '
        'try again.',
      );
    }
  }

  Future<String> _storePhoto(XFile file) async {
    final directory = await _directory('photos');
    final name = 'photo_${_stamp()}_${_sequence++}.jpg';
    final target = p.join(directory.path, name);

    final dimensions = await _dimensions(file);
    final targetSize = _fitWithin(dimensions, 1280);

    final result = await FlutterImageCompress.compressAndGetFile(
      file.path,
      target,
      minWidth: targetSize.width,
      minHeight: targetSize.height,
      quality: 80,
      format: CompressFormat.jpeg,
      autoCorrectionAngle: true,
    );
    if (result == null) {
      throw const MediaFailure(
        'That photo could not be prepared. Try a different one.',
      );
    }
    return p.join('media', 'photos', name);
  }

  /// Reads the image header only, so dimension detection stays cheap.
  Future<({int width, int height})> _dimensions(XFile file) async {
    try {
      final bytes = await file.readAsBytes();
      final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
      final descriptor = await ui.ImageDescriptor.encoded(buffer);
      final size = (width: descriptor.width, height: descriptor.height);
      descriptor.dispose();
      buffer.dispose();
      return size;
    } catch (_) {
      return (width: 1280, height: 1280);
    }
  }

  /// Computes bounds that cap the long side at [maxSide] and never upscale.
  ({int width, int height}) _fitWithin(
    ({int width, int height}) source,
    int maxSide,
  ) {
    final longest = source.width > source.height ? source.width : source.height;
    if (longest <= maxSide || longest <= 0) return source;
    final scale = maxSide / longest;
    final width = (source.width * scale).round().clamp(1, maxSide);
    final height = (source.height * scale).round().clamp(1, maxSide);
    return (width: width, height: height);
  }

  @override
  Future<StoredVideo?> pickAndStoreVideo({required MediaSource source}) async {
    try {
      final picked = await _picker.pickVideo(
        source: source == MediaSource.camera
            ? ImageSource.camera
            : ImageSource.gallery,
        maxDuration: AppConstants.maxVideoDuration,
      );
      if (picked == null) return null;

      final sourceFile = File(picked.path);
      final info = await VideoCompress.getMediaInfo(picked.path);
      final duration = Duration(milliseconds: (info.duration ?? 0).round());
      final inputSize = info.filesize ?? await sourceFile.length();

      final durationProblem = MediaValidators.videoDuration(duration);
      if (durationProblem != null) throw MediaFailure(durationProblem);
      final sizeProblem = MediaValidators.videoSize(inputSize);
      if (sizeProblem != null) throw MediaFailure(sizeProblem);

      final compressed = await VideoCompress.compressVideo(
        picked.path,
        quality: VideoQuality.Res1280x720Quality,
        deleteOrigin: false,
        includeAudio: true,
      );
      final processed = compressed?.file ?? sourceFile;
      final finalDuration = Duration(
        milliseconds: (compressed?.duration ?? info.duration ?? 0).round(),
      );
      final finalSize = compressed?.filesize ?? await processed.length();

      final directory = await _directory('videos');
      final stamp = _stamp();
      final name = 'video_$stamp.mp4';
      final target = File(p.join(directory.path, name));
      if (!await target.exists() || processed.path != target.path) {
        await processed.copy(target.path);
      }

      final thumbnailPath = await _storeThumbnail(
        processed.path,
        directory,
        stamp,
      );

      return StoredVideo(
        path: p.join('media', 'videos', name),
        thumbnailPath: thumbnailPath,
        duration: finalDuration > Duration.zero ? finalDuration : duration,
        sizeBytes: finalSize,
      );
    } on MediaFailure {
      rethrow;
    } catch (_) {
      throw const MediaFailure(
        'Could not add that video. Check camera and microphone permissions, '
        'then try again.',
      );
    } finally {
      // Release the native compressor so the next pick starts cleanly.
      try {
        await VideoCompress.deleteAllCache();
      } catch (_) {
        // Best effort only.
      }
    }
  }

  Future<String> _storeThumbnail(
    String videoPath,
    Directory directory,
    String stamp,
  ) async {
    try {
      final thumbnail = await VideoCompress.getFileThumbnail(
        videoPath,
        quality: 80,
        position: 500,
      );
      final name = 'video_${stamp}_thumb.jpg';
      final target = File(p.join(directory.path, name));
      await thumbnail.copy(target.path);
      return p.join('media', 'videos', name);
    } catch (_) {
      return '';
    }
  }

  Future<Directory> _directory(String kind) async {
    final documents = await getApplicationDocumentsDirectory();
    final directory = Directory(p.join(documents.path, 'media', kind));
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }
    return directory;
  }

  String _stamp() => DateTime.now().microsecondsSinceEpoch.toString();

  @override
  Future<void> deleteFiles(Iterable<String> paths) async {
    for (final path in paths) {
      if (path.isEmpty || isBundledAsset(path) || isRemotePath(path)) {
        continue;
      }
      try {
        final file = File(resolveMediaPath(path));
        if (await file.exists()) await file.delete();
      } catch (_) {
        // A missing file is already the desired state.
      }
    }
  }
}

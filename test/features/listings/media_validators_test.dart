import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/core/media/media_service.dart';

void main() {
  group('photo count', () {
    test('accepts one to five photos', () {
      expect(MediaValidators.photoCount(1), isNull);
      expect(MediaValidators.photoCount(5), isNull);
    });

    test('requires at least one photo', () {
      expect(MediaValidators.photoCount(0), 'Add at least one photo.');
    });

    test('caps the listing at five photos', () {
      expect(MediaValidators.photoCount(6), 'Add up to 5 photos.');
    });
  });

  group('video duration', () {
    test('accepts clips up to twenty seconds', () {
      expect(MediaValidators.videoDuration(const Duration(seconds: 1)), isNull);
      expect(
        MediaValidators.videoDuration(const Duration(seconds: 20)),
        isNull,
      );
    });

    test('rejects clips longer than twenty seconds', () {
      expect(
        MediaValidators.videoDuration(const Duration(seconds: 21)),
        contains('20 seconds'),
      );
    });

    test('rejects an unreadable clip', () {
      expect(
        MediaValidators.videoDuration(Duration.zero),
        contains('could not be read'),
      );
    });
  });

  group('video size', () {
    test('accepts clips up to twenty-five megabytes', () {
      expect(MediaValidators.videoSize(1), isNull);
      expect(MediaValidators.videoSize(25 * 1024 * 1024), isNull);
    });

    test('rejects clips over twenty-five megabytes', () {
      expect(
        MediaValidators.videoSize(25 * 1024 * 1024 + 1),
        contains('25 MB'),
      );
    });

    test('rejects an empty file', () {
      expect(MediaValidators.videoSize(0), contains('could not be read'));
    });
  });
}

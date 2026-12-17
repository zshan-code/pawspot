import 'media_service.dart';

/// Platforms without a camera or gallery keep the app usable and only disable
/// media picking.
MediaService createMediaService() => const NoopMediaService();

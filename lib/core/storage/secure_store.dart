import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Thin seam around secure storage so repositories can be tested without a
/// platform plugin.
abstract interface class SecureStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
  Future<void> clear();
}

/// Chooses the platform keystore on mobile and the web-safe store in a
/// browser. Mobile behaviour is unchanged; the web store is a preview guard.
SecureStore createSecureStore() {
  if (kIsWeb) return WebPreviewSecureStore();
  return const PlatformSecureStore();
}

/// Keychain (iOS) / Keystore-backed (Android) storage.
class PlatformSecureStore implements SecureStore {
  const PlatformSecureStore([this._storage = const FlutterSecureStorage()]);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<void> clear() => _storage.deleteAll();
}

/// Web preview storage.
///
/// [FlutterSecureStorage] works in Chrome on `localhost` using WebCrypto. On
/// plain HTTP or a browser without the required crypto APIs it can fail, so
/// every call is guarded and mirrored into memory. That keeps the preview
/// totally usable (a page refresh may sign you out) without ever crashing the
/// app. This is not used on Android or iOS.
class WebPreviewSecureStore implements SecureStore {
  WebPreviewSecureStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  final Map<String, String> _memoryFallback = {};

  @override
  Future<String?> read(String key) async {
    try {
      final value = await _storage.read(key: key);
      if (value != null) _memoryFallback[key] = value;
      return value ?? _memoryFallback[key];
    } catch (error) {
      debugPrint('Pawspot web secure storage read fallback: $error');
      return _memoryFallback[key];
    }
  }

  @override
  Future<void> write(String key, String value) async {
    _memoryFallback[key] = value;
    try {
      await _storage.write(key: key, value: value);
    } catch (error) {
      debugPrint('Pawspot web secure storage write fallback: $error');
    }
  }

  @override
  Future<void> delete(String key) async {
    _memoryFallback.remove(key);
    try {
      await _storage.delete(key: key);
    } catch (error) {
      debugPrint('Pawspot web secure storage delete fallback: $error');
    }
  }

  @override
  Future<void> clear() async {
    _memoryFallback.clear();
    try {
      await _storage.deleteAll();
    } catch (error) {
      debugPrint('Pawspot web secure storage clear fallback: $error');
    }
  }
}

/// In-memory implementation used by tests and previews.
class InMemorySecureStore implements SecureStore {
  final Map<String, String> _values = {};

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<void> clear() async => _values.clear();
}

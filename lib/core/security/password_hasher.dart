import 'dart:convert';
import 'dart:isolate';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';

/// A stored password credential. The password itself is never persisted.
class PasswordHash {
  const PasswordHash({
    required this.hash,
    required this.salt,
    required this.iterations,
  });

  final String hash;
  final String salt;
  final int iterations;

  String get algorithm => 'pbkdf2-hmac-sha256';
}

/// PBKDF2-HMAC-SHA256 password hashing with a per-user random salt.
///
/// Derivation runs on a background isolate so the UI stays responsive on
/// low-end phones. Short passwords still take real work to brute-force.
class PasswordHasher {
  const PasswordHasher({this.iterations = 120000, this.runInBackground = true});

  final int iterations;
  final bool runInBackground;

  static const int saltLength = 16;
  static const int keyLength = 32;

  Future<PasswordHash> create(String password) async {
    final salt = _randomBytes(saltLength);
    final key = await _derive(
      password: password,
      salt: salt,
      iterations: iterations,
    );
    return PasswordHash(
      hash: base64Encode(key),
      salt: base64Encode(salt),
      iterations: iterations,
    );
  }

  Future<bool> verify(String password, PasswordHash credential) async {
    try {
      final key = await _derive(
        password: password,
        salt: base64Decode(credential.salt),
        iterations: credential.iterations,
      );
      return _constantTimeEquals(key, base64Decode(credential.hash));
    } on FormatException {
      return false;
    }
  }

  Future<List<int>> _derive({
    required String password,
    required List<int> salt,
    required int iterations,
  }) async {
    // Web has no isolates. The preview derives on the main thread instead;
    // native builds keep the background isolate so the UI never janks.
    if (!runInBackground || kIsWeb) {
      return _pbkdf2(password, salt, iterations);
    }
    return Isolate.run(() => _pbkdf2(password, salt, iterations));
  }

  static Future<List<int>> _pbkdf2(
    String password,
    List<int> salt,
    int iterations,
  ) async {
    final algorithm = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: iterations,
      bits: keyLength * 8,
    );
    final key = await algorithm.deriveKey(
      secretKey: SecretKey(utf8.encode(password)),
      nonce: salt,
    );
    return key.extractBytes();
  }

  static Uint8List _randomBytes(int length) {
    final random = Random.secure();
    return Uint8List.fromList(
      List<int>.generate(length, (_) => random.nextInt(256)),
    );
  }

  static bool _constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var difference = 0;
    for (var i = 0; i < a.length; i++) {
      difference |= a[i] ^ b[i];
    }
    return difference == 0;
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/core/security/password_hasher.dart';

void main() {
  const hasher = PasswordHasher(iterations: 1000, runInBackground: false);

  group('PasswordHasher', () {
    test('creates a salted PBKDF2 credential that verifies', () async {
      final credential = await hasher.create('Pawspot123');

      expect(credential.hash, isNotEmpty);
      expect(credential.salt, isNotEmpty);
      expect(credential.iterations, 1000);
      expect(credential.hash, isNot(contains('Pawspot123')));
      expect(await hasher.verify('Pawspot123', credential), isTrue);
      expect(await hasher.verify('pawspot123', credential), isFalse);
      expect(await hasher.verify('Pawspot1234', credential), isFalse);
    });

    test('uses a different salt for the same password', () async {
      final first = await hasher.create('Pawspot123');
      final second = await hasher.create('Pawspot123');

      expect(first.salt, isNot(second.salt));
      expect(first.hash, isNot(second.hash));
    });

    test('rejects malformed stored credentials safely', () async {
      const broken = PasswordHash(
        hash: 'not base64 !!!',
        salt: 'also bad !!!',
        iterations: 1000,
      );

      expect(await hasher.verify('Pawspot123', broken), isFalse);
    });
  });
}

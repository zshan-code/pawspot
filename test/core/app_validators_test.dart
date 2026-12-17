import 'package:flutter_test/flutter_test.dart';
import 'package:pawspot/core/utils/app_validators.dart';

void main() {
  group('name', () {
    test('accepts a normal name', () {
      expect(AppValidators.name('Amara Khan'), isNull);
    });

    test('rejects empty and one-character names', () {
      expect(AppValidators.name(''), isNotNull);
      expect(AppValidators.name('  '), isNotNull);
      expect(AppValidators.name('A'), isNotNull);
    });
  });

  group('email', () {
    test('accepts common email shapes', () {
      expect(AppValidators.email('amara@pawspot.pk'), isNull);
      expect(AppValidators.email('first.last+tag@example.co'), isNull);
    });

    test('rejects malformed email', () {
      expect(AppValidators.email(''), isNotNull);
      expect(AppValidators.email('amara'), isNotNull);
      expect(AppValidators.email('amara@'), isNotNull);
      expect(AppValidators.email('amara @pawspot.pk'), isNotNull);
    });
  });

  group('phone', () {
    test('accepts Pakistani mobile formats', () {
      expect(AppValidators.phone('03001234567'), isNull);
      expect(AppValidators.phone('0300 1234567'), isNull);
      expect(AppValidators.phone('+92 300 1234567'), isNull);
      expect(AppValidators.phone('0092 300 1234567'), isNull);
      expect(AppValidators.phone('923001234567'), isNull);
    });

    test('rejects invalid numbers', () {
      expect(AppValidators.phone(''), isNotNull);
      expect(AppValidators.phone('12345'), isNotNull);
      expect(AppValidators.phone('0213456789'), isNotNull);
      expect(AppValidators.phone('0300 1234'), isNotNull);
    });

    test('normalizes to the local 11-digit form', () {
      expect(AppValidators.normalizePhone('+92 300 1234567'), '03001234567');
      expect(AppValidators.normalizePhone('0092-321-1234567'), '03211234567');
      expect(AppValidators.normalizePhone('0345 1234567'), '03451234567');
    });
  });

  group('password', () {
    test('requires length, a letter and a number', () {
      expect(AppValidators.password('Pawspot123'), isNull);
      expect(AppValidators.password('short1'), isNotNull);
      expect(AppValidators.password('onlyletters'), isNotNull);
      expect(AppValidators.password('12345678'), isNotNull);
      expect(AppValidators.password(''), isNotNull);
    });

    test('checks confirmation', () {
      expect(AppValidators.confirmPassword('Pawspot123', 'Pawspot123'), isNull);
      expect(
        AppValidators.confirmPassword('Pawspot124', 'Pawspot123'),
        isNotNull,
      );
      expect(AppValidators.confirmPassword('', 'Pawspot123'), isNotNull);
    });
  });
}

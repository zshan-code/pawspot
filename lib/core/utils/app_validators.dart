/// Validation for every auth field. Pure functions so they are easy to test.
abstract final class AppValidators {
  static final RegExp _email = RegExp(
    r"^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)+$",
  );

  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your name.';
    if (v.length < 2) return 'That name looks a little short.';
    if (v.length > 80) return 'Please keep your name under 80 characters.';
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your email.';
    if (!_email.hasMatch(v)) return 'Enter a valid email address.';
    if (v.length > 190) return 'That email is too long.';
    return null;
  }

  /// Accepts 03001234567, 3001234567, +923001234567 and similar.
  static String? phone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Please enter your phone number.';
    final compact = v.replaceAll(RegExp(r'[\s\-()]'), '');
    if (!RegExp(r'^\+?\d{10,15}$').hasMatch(compact)) {
      return 'Enter a valid phone number, like 0300 1234567.';
    }
    final local = compact
        .replaceFirst(RegExp(r'^\+92'), '0')
        .replaceFirst(RegExp(r'^0092'), '0')
        .replaceFirst(RegExp(r'^92'), '0');
    if (!RegExp(r'^03\d{9}$').hasMatch(local)) {
      return 'Enter a valid Pakistani mobile number.';
    }
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'Please choose a password.';
    if (v.length < 8) return 'Use at least 8 characters.';
    if (v.length > 72) return 'Please keep it under 72 characters.';
    if (!RegExp(r'[A-Za-z]').hasMatch(v) || !RegExp(r'\d').hasMatch(v)) {
      return 'Include at least one letter and one number.';
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) return 'Please repeat your password.';
    if (value != password) return 'Those passwords do not match.';
    return null;
  }

  /// Canonical local form used for storage: 03001234567.
  static String normalizePhone(String value) {
    final compact = value.replaceAll(RegExp(r'[\s\-()]'), '');
    return compact
        .replaceFirst(RegExp(r'^\+92'), '0')
        .replaceFirst(RegExp(r'^0092'), '0')
        .replaceFirst(RegExp(r'^92'), '0');
  }

  static String normalizeEmail(String value) => value.trim().toLowerCase();
}

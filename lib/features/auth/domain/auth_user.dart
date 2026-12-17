import 'package:material_ui/material_ui.dart';

/// The signed-in person, without any credential material.
@immutable
class AuthUser {
  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.createdAt,
    this.avatarPath,
  });

  final int id;
  final String name;
  final String email;
  final String phone;
  final DateTime createdAt;
  final String? avatarPath;

  String get firstName {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return 'there';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }

  AuthUser copyWith({
    String? name,
    String? email,
    String? phone,
    String? avatarPath,
  }) {
    return AuthUser(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      createdAt: createdAt,
      avatarPath: avatarPath ?? this.avatarPath,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuthUser &&
          other.id == id &&
          other.name == name &&
          other.email == email &&
          other.phone == phone &&
          other.createdAt == createdAt &&
          other.avatarPath == avatarPath;

  @override
  int get hashCode =>
      Object.hash(id, name, email, phone, createdAt, avatarPath);
}

/// A row in the account switcher: a person plus when they were last active.
@immutable
class SavedAccount {
  const SavedAccount({
    required this.user,
    required this.lastUsedAt,
    required this.isCurrent,
  });

  final AuthUser user;
  final DateTime lastUsedAt;
  final bool isCurrent;
}

/// Everything needed to create an account.
@immutable
class SignUpRequest {
  const SignUpRequest({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
  });

  final String name;
  final String email;
  final String phone;
  final String password;
}

/// A user-presentable auth error.
class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

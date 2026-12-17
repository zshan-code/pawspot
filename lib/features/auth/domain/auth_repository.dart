import 'auth_user.dart';

/// Auth boundary. A remote backend would implement this same interface and
/// keep the presentation layer unchanged.
abstract interface class AuthRepository {
  /// Creates an account, starts a session and saves the account for switching.
  Future<AuthUser> signUp(SignUpRequest request);

  /// Verifies credentials and starts a fresh local session.
  Future<AuthUser> signIn({required String email, required String password});

  /// Restores the active session on app start, if it is still valid.
  Future<AuthUser?> restoreSession();

  /// Clears the active session but keeps the account switchable on this device.
  Future<void> signOut();

  /// Up to three recently used accounts on this device.
  Future<List<SavedAccount>> savedAccounts({required int? currentUserId});

  /// Switches to a saved account without asking for a password.
  Future<AuthUser> switchTo(int userId);

  /// Removes an account and its token from this device.
  Future<void> removeSavedAccount(int userId);

  /// Updates the locally stored avatar path after an image is copied.
  Future<AuthUser> updateAvatar(int userId, String? avatarPath);
}

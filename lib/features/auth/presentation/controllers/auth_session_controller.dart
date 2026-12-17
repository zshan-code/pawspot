import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/providers/app_providers.dart';
import '../../domain/auth_repository.dart';
import '../../domain/auth_user.dart';

/// The active local session.
@immutable
class SessionState {
  const SessionState({this.user});

  final AuthUser? user;

  bool get isAuthenticated => user != null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is SessionState && other.user == user;

  @override
  int get hashCode => user.hashCode;
}

/// Increments whenever the active account changes. Feature controllers watch
/// this so chat badges, listings and favourites reload without a restart.
final sessionEpochProvider = NotifierProvider<SessionEpoch, int>(
  SessionEpoch.new,
);

/// A monotonically increasing token for the current account session.
class SessionEpoch extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state = state + 1;
}

/// Owns sign-in, sign-out and account switching. Widgets call these methods
/// and handle UI concerns such as busy flags and error banners.
final sessionControllerProvider =
    NotifierProvider<AuthSessionController, SessionState>(
      AuthSessionController.new,
    );

class AuthSessionController extends Notifier<SessionState> {
  @override
  SessionState build() {
    return SessionState(user: ref.watch(initialAuthUserProvider));
  }

  AuthRepository get _repository => ref.read(authRepositoryProvider);

  Future<void> signIn({required String email, required String password}) async {
    final user = await _repository.signIn(email: email, password: password);
    _setUser(user);
  }

  Future<void> signUp(SignUpRequest request) async {
    final user = await _repository.signUp(request);
    _setUser(user);
  }

  Future<void> signOut() async {
    await _repository.signOut();
    state = const SessionState();
    _onSessionChanged();
  }

  /// Switches instantly using the token kept in secure storage.
  Future<void> switchAccount(int userId) async {
    final user = await _repository.switchTo(userId);
    _setUser(user);
  }

  /// Removing the current account signs the person out.
  Future<void> removeSavedAccount(int userId) async {
    await _repository.removeSavedAccount(userId);
    if (state.user?.id == userId) {
      state = const SessionState();
    }
    _onSessionChanged();
  }

  Future<void> updateAvatar(String? relativePath) async {
    final current = state.user;
    if (current == null) return;
    final updated = await _repository.updateAvatar(current.id, relativePath);
    state = SessionState(user: updated);
  }

  /// Clears local data through the demo service, then signs out.
  Future<void> resetDemoData() async {
    await ref.read(demoDataServiceProvider).resetDemoData();
    await ref.read(secureStoreProvider).clear();
    state = const SessionState();
    _onSessionChanged();
  }

  void _setUser(AuthUser user) {
    state = SessionState(user: user);
    _onSessionChanged();
  }

  /// Every account-scoped provider watches [sessionEpochProvider], so this
  /// single bump invalidates chats, badges, listings and favourites at once.
  /// Later milestones only need to watch the epoch; no provider depends on
  /// being manually invalidated from inside this controller.
  void _onSessionChanged() {
    ref.read(sessionEpochProvider.notifier).bump();
  }
}

/// Up to three recently used accounts, refreshed after every switch.
final savedAccountsProvider = FutureProvider<List<SavedAccount>>((ref) {
  ref.watch(sessionEpochProvider);
  final session = ref.watch(sessionControllerProvider);
  return ref
      .watch(authRepositoryProvider)
      .savedAccounts(currentUserId: session.user?.id);
});

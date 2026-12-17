import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/db/demo_data_service.dart';
import '../../../../core/providers/app_providers.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../../data/chat_repository_impl.dart';
import '../../domain/chat.dart';
import '../../domain/chat_auto_reply.dart';
import '../../domain/chat_repository.dart';

/// Local chat repository. A Firebase/Supabase implementation would replace
/// this provider value; no screen changes.
final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(database: ref.watch(appDatabaseProvider));
});

/// Injected so tests can remove the 1.5–3 second typing delay.
final autoReplySchedulerProvider = Provider<AutoReplyScheduler>((ref) {
  return const DelayedAutoReplyScheduler();
});

/// Every visible thread for the active account, newest activity first.
final chatConversationsProvider = StreamProvider<List<ChatConversation>>((ref) {
  ref.watch(sessionEpochProvider);
  final user = ref.watch(
    sessionControllerProvider.select((session) => session.user),
  );
  if (user == null) return Stream.value(const <ChatConversation>[]);
  return ref.watch(chatRepositoryProvider).watchConversations(user.id);
});

/// Live total used by the Chats destination badge.
final chatUnreadCountProvider = Provider<int>((ref) {
  final conversations =
      ref.watch(chatConversationsProvider).value ?? const <ChatConversation>[];
  return conversations.fold<int>(0, (sum, chat) => sum + chat.unreadCount);
});

final chatConversationProvider = StreamProvider.family<ChatConversation?, int>((
  ref,
  conversationId,
) {
  ref.watch(sessionEpochProvider);
  final user = ref.watch(
    sessionControllerProvider.select((session) => session.user),
  );
  if (user == null) return Stream.value(null);
  return ref
      .watch(chatRepositoryProvider)
      .watchConversation(conversationId: conversationId, userId: user.id);
});

final chatMessagesProvider = StreamProvider.family<List<ChatMessage>, int>((
  ref,
  conversationId,
) {
  ref.watch(sessionEpochProvider);
  final user = ref.watch(
    sessionControllerProvider.select((session) => session.user),
  );
  if (user == null) return Stream.value(const <ChatMessage>[]);
  return ref
      .watch(chatRepositoryProvider)
      .watchMessages(conversationId: conversationId, userId: user.id);
});

/// True while the seeded demo partner is "typing" a scripted reply.
final chatTypingProvider =
    NotifierProvider.family<ChatTypingController, bool, int>(
      ChatTypingController.new,
    );

class ChatTypingController extends Notifier<bool> {
  ChatTypingController(this.conversationId);

  final int conversationId;

  @override
  bool build() => false;

  void setTyping(bool value) {
    if (state == value) return;
    state = value;
  }
}

/// Sending plus the local demo reply. Keeping this in one place means the chat
/// screen only calls [ChatActions.send] and watches the message stream.
final chatActionsProvider = Provider<ChatActions>(ChatActions.new);

class ChatActions {
  ChatActions(this._ref);

  final Ref _ref;

  Future<void> send({
    required ChatConversation conversation,
    required int senderId,
    required String body,
  }) async {
    final repository = _ref.read(chatRepositoryProvider);
    await repository.sendMessage(
      conversationId: conversation.id,
      senderId: senderId,
      body: body,
    );

    // The message is already visible. The demo reply runs in the background so
    // the composer clears immediately and the typing indicator is honest.
    if (!DemoDataService.isDemoEmail(conversation.otherUserEmail)) return;
    unawaited(_deliverDemoReply(conversation, body));
  }

  Future<void> _deliverDemoReply(
    ChatConversation conversation,
    String incoming,
  ) async {
    final repository = _ref.read(chatRepositoryProvider);
    final typing = _ref.read(chatTypingProvider(conversation.id).notifier);
    typing.setTyping(true);
    try {
      await _ref
          .read(autoReplySchedulerProvider)
          .wait(ChatAutoReply.delayFor(incoming));
      await repository.sendMessage(
        conversationId: conversation.id,
        senderId: conversation.otherUserId,
        body: ChatAutoReply.replyFor(incoming),
      );
      // A demo partner "reads" your message when they reply, so the sent
      // receipt can demonstrate the read state without a real backend.
      await repository.markRead(
        conversationId: conversation.id,
        userId: conversation.otherUserId,
      );
    } catch (_) {
      // A demo flourish must never make the real send look failed.
    } finally {
      typing.setTyping(false);
    }
  }
}

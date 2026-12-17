import 'chat.dart';

/// Local-only chat access. Drift streams keep every screen reactive without a
/// polling loop.
///
/// A real backend (Firebase, Supabase or a REST service) would replace the
/// implementation behind this interface with websocket-backed streams and
/// server-side read receipts. The presentation layer depends only on this
/// contract, so no chat screen or widget would change.
abstract class ChatRepository {
  /// Threads visible to [userId], newest activity first. Deletion is per side.
  Stream<List<ChatConversation>> watchConversations(int userId);

  /// One thread for the viewer, or null if it is missing or deleted for them.
  Stream<ChatConversation?> watchConversation({
    required int conversationId,
    required int userId,
  });

  /// Messages in send order. Marking read is a separate write.
  Stream<List<ChatMessage>> watchMessages({
    required int conversationId,
    required int userId,
  });

  /// Opens the single thread for this listing/pair, creating it when needed.
  ///
  /// [otherUserId] is required when the active user owns the listing (for
  /// example an accepted caretaker). Self-chat is rejected.
  Future<int> openConversation({
    required int listingId,
    required int userId,
    int? otherUserId,
  });

  Future<ChatConversation?> conversationById({
    required int conversationId,
    required int userId,
  });

  Future<ChatMessage> sendMessage({
    required int conversationId,
    required int senderId,
    required String body,
  });

  /// Clears my unread count and stamps the other side's messages as read.
  Future<void> markRead({required int conversationId, required int userId});

  /// Hides the thread for one participant only.
  Future<void> deleteForMe({required int conversationId, required int userId});

  Future<void> blockConversation({
    required int conversationId,
    required int userId,
  });

  Future<void> unblockConversation({
    required int conversationId,
    required int userId,
  });

  /// Writes a local report row. Nothing leaves the device.
  Future<void> reportConversation({
    required int conversationId,
    required int reporterId,
    required String reason,
  });
}

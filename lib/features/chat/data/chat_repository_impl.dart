import '../../../../core/db/app_database.dart';
import '../domain/chat.dart';
import '../domain/chat_repository.dart';
import 'daos/chat_dao.dart';

/// Local implementation of [ChatRepository].
///
/// Swapping this for a Firebase or Supabase implementation is the only change
/// a real two-device backend would need: the screens watch these same streams
/// and never talk to drift directly.
class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl({required AppDatabase database}) : _dao = database.chatDao;

  final ChatDao _dao;

  @override
  Stream<List<ChatConversation>> watchConversations(int userId) {
    return _dao.watchConversations(userId);
  }

  @override
  Stream<ChatConversation?> watchConversation({
    required int conversationId,
    required int userId,
  }) {
    return _dao.watchConversation(
      conversationId: conversationId,
      userId: userId,
    );
  }

  @override
  Stream<List<ChatMessage>> watchMessages({
    required int conversationId,
    required int userId,
  }) {
    return _dao.watchMessages(conversationId: conversationId, userId: userId);
  }

  @override
  Future<int> openConversation({
    required int listingId,
    required int userId,
    int? otherUserId,
  }) {
    return _dao.openConversation(
      listingId: listingId,
      userId: userId,
      otherUserId: otherUserId,
    );
  }

  @override
  Future<ChatConversation?> conversationById({
    required int conversationId,
    required int userId,
  }) {
    return _dao.conversationById(
      conversationId: conversationId,
      userId: userId,
    );
  }

  @override
  Future<ChatMessage> sendMessage({
    required int conversationId,
    required int senderId,
    required String body,
  }) {
    return _dao.sendMessage(
      conversationId: conversationId,
      senderId: senderId,
      body: body,
    );
  }

  @override
  Future<void> markRead({required int conversationId, required int userId}) {
    return _dao.markRead(conversationId: conversationId, userId: userId);
  }

  @override
  Future<void> deleteForMe({required int conversationId, required int userId}) {
    return _dao.deleteForMe(conversationId: conversationId, userId: userId);
  }

  @override
  Future<void> blockConversation({
    required int conversationId,
    required int userId,
  }) {
    return _dao.blockConversation(
      conversationId: conversationId,
      userId: userId,
    );
  }

  @override
  Future<void> unblockConversation({
    required int conversationId,
    required int userId,
  }) {
    return _dao.unblockConversation(
      conversationId: conversationId,
      userId: userId,
    );
  }

  @override
  Future<void> reportConversation({
    required int conversationId,
    required int reporterId,
    required String reason,
  }) {
    return _dao.reportConversation(
      conversationId: conversationId,
      reporterId: reporterId,
      reason: reason,
    );
  }
}

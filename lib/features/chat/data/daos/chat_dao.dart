import 'package:drift/drift.dart';

import '../../../../core/db/app_database.dart';
import '../../../../core/db/tables.dart';
import '../../domain/chat.dart';

part 'chat_dao.g.dart';

/// All conversation and message SQL. The repository owns policy and
/// validation; this class only knows tables, joins and reactive queries.
@DriftAccessor(tables: [Conversations, Messages, Users, Listings, Reports])
class ChatDao extends DatabaseAccessor<AppDatabase> with _$ChatDaoMixin {
  ChatDao(super.db);

  Expression<bool> _participates(int userId) {
    return conversations.buyerId.equals(userId) |
        conversations.sellerId.equals(userId);
  }

  Stream<List<ChatConversation>> watchConversations(int userId) {
    final buyerUser = alias(users, 'buyer_user');
    final sellerUser = alias(users, 'seller_user');
    final query =
        select(conversations).join([
            innerJoin(listings, listings.id.equalsExp(conversations.listingId)),
            innerJoin(buyerUser, buyerUser.id.equalsExp(conversations.buyerId)),
            innerJoin(
              sellerUser,
              sellerUser.id.equalsExp(conversations.sellerId),
            ),
          ])
          ..where(
            (conversations.buyerId.equals(userId) &
                    conversations.buyerDeletedAt.isNull()) |
                (conversations.sellerId.equals(userId) &
                    conversations.sellerDeletedAt.isNull()),
          )
          ..orderBy([
            OrderingTerm.desc(conversations.lastMessageAt),
            OrderingTerm.desc(conversations.id),
          ]);

    return query.watch().map(
      (rows) => rows
          .map(
            (row) => _mapConversation(
              row.readTable(conversations),
              row.readTable(listings),
              row.readTable(buyerUser),
              row.readTable(sellerUser),
              userId,
            ),
          )
          .toList(),
    );
  }

  Stream<ChatConversation?> watchConversation({
    required int conversationId,
    required int userId,
  }) {
    final buyerUser = alias(users, 'buyer_user');
    final sellerUser = alias(users, 'seller_user');
    final query =
        select(conversations).join([
          innerJoin(listings, listings.id.equalsExp(conversations.listingId)),
          innerJoin(buyerUser, buyerUser.id.equalsExp(conversations.buyerId)),
          innerJoin(
            sellerUser,
            sellerUser.id.equalsExp(conversations.sellerId),
          ),
        ])..where(
          conversations.id.equals(conversationId) &
              _participates(userId) &
              ((conversations.buyerId.equals(userId) &
                      conversations.buyerDeletedAt.isNull()) |
                  (conversations.sellerId.equals(userId) &
                      conversations.sellerDeletedAt.isNull())),
        );

    return query.watchSingleOrNull().map((row) {
      if (row == null) return null;
      return _mapConversation(
        row.readTable(conversations),
        row.readTable(listings),
        row.readTable(buyerUser),
        row.readTable(sellerUser),
        userId,
      );
    });
  }

  Stream<List<ChatMessage>> watchMessages({
    required int conversationId,
    required int userId,
  }) {
    final query =
        select(messages).join([
            innerJoin(
              conversations,
              conversations.id.equalsExp(messages.conversationId),
            ),
          ])
          ..where(
            conversations.id.equals(conversationId) & _participates(userId),
          )
          ..orderBy([
            OrderingTerm.asc(messages.createdAt),
            OrderingTerm.asc(messages.id),
          ]);

    return query.watch().map(
      (rows) =>
          rows.map((row) => _mapMessage(row.readTable(messages))).toList(),
    );
  }

  Future<ChatConversation?> conversationById({
    required int conversationId,
    required int userId,
  }) async {
    final buyerUser = alias(users, 'buyer_user');
    final sellerUser = alias(users, 'seller_user');
    final query = select(conversations).join([
      innerJoin(listings, listings.id.equalsExp(conversations.listingId)),
      innerJoin(buyerUser, buyerUser.id.equalsExp(conversations.buyerId)),
      innerJoin(sellerUser, sellerUser.id.equalsExp(conversations.sellerId)),
    ])..where(conversations.id.equals(conversationId) & _participates(userId));

    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _mapConversation(
      row.readTable(conversations),
      row.readTable(listings),
      row.readTable(buyerUser),
      row.readTable(sellerUser),
      userId,
    );
  }

  Future<int> openConversation({
    required int listingId,
    required int userId,
    int? otherUserId,
  }) {
    return transaction(() async {
      final listing = await (select(
        listings,
      )..where((row) => row.id.equals(listingId))).getSingleOrNull();
      if (listing == null) {
        throw const ChatFailure('This listing no longer exists.');
      }

      final sellerId = listing.ownerId;
      final int buyerId;
      if (userId == sellerId) {
        if (otherUserId == null) {
          throw const ChatFailure('Choose the person you want to message.');
        }
        if (otherUserId == sellerId) {
          throw const ChatFailure('You cannot message yourself.');
        }
        buyerId = otherUserId;
      } else {
        buyerId = userId;
      }

      if (buyerId == sellerId) {
        throw const ChatFailure('You cannot message yourself.');
      }

      final existing =
          await (select(conversations)..where(
                (row) =>
                    row.listingId.equals(listingId) &
                    row.buyerId.equals(buyerId) &
                    row.sellerId.equals(sellerId),
              ))
              .getSingleOrNull();

      final now = DateTime.now();
      if (existing != null) {
        final mineDeleted = existing.buyerId == userId
            ? existing.buyerDeletedAt
            : existing.sellerDeletedAt;
        if (mineDeleted != null) {
          await (update(
            conversations,
          )..where((row) => row.id.equals(existing.id))).write(
            existing.buyerId == userId
                ? const ConversationsCompanion(buyerDeletedAt: Value(null))
                : const ConversationsCompanion(sellerDeletedAt: Value(null)),
          );
        }
        return existing.id;
      }

      return into(conversations).insert(
        ConversationsCompanion.insert(
          listingId: listingId,
          buyerId: buyerId,
          sellerId: sellerId,
          createdAt: now,
          lastMessageAt: now,
        ),
      );
    });
  }

  Future<ChatMessage> sendMessage({
    required int conversationId,
    required int senderId,
    required String body,
  }) {
    return transaction(() async {
      final conversation = await (select(
        conversations,
      )..where((row) => row.id.equals(conversationId))).getSingleOrNull();
      if (conversation == null) {
        throw const ChatFailure('This conversation no longer exists.');
      }
      if (conversation.buyerId != senderId &&
          conversation.sellerId != senderId) {
        throw const ChatFailure('You are not part of this conversation.');
      }
      if (conversation.blockedById != null) {
        throw const ChatFailure('This conversation is read-only.');
      }

      final text = body.trim();
      if (text.isEmpty) {
        throw const ChatFailure('Write a message first.');
      }
      if (text.length > 1000) {
        throw const ChatFailure('Keep messages under 1000 characters.');
      }

      final now = DateTime.now();
      final id = await into(messages).insert(
        MessagesCompanion.insert(
          conversationId: conversationId,
          senderId: senderId,
          body: text,
          createdAt: now,
        ),
      );

      final senderIsBuyer = conversation.buyerId == senderId;
      await (update(
        conversations,
      )..where((row) => row.id.equals(conversationId))).write(
        ConversationsCompanion(
          lastMessageAt: Value(now),
          lastMessageBody: Value(text),
          lastMessageSenderId: Value(senderId),
          buyerUnread: Value(
            senderIsBuyer
                ? conversation.buyerUnread
                : conversation.buyerUnread + 1,
          ),
          sellerUnread: Value(
            senderIsBuyer
                ? conversation.sellerUnread + 1
                : conversation.sellerUnread,
          ),
          // A new message resurfaces the thread for the recipient even if
          // they had deleted their local copy earlier.
          buyerDeletedAt: Value(
            senderIsBuyer ? conversation.buyerDeletedAt : null,
          ),
          sellerDeletedAt: Value(
            senderIsBuyer ? null : conversation.sellerDeletedAt,
          ),
        ),
      );

      return ChatMessage(
        id: id,
        conversationId: conversationId,
        senderId: senderId,
        body: text,
        createdAt: now,
      );
    });
  }

  Future<void> markRead({
    required int conversationId,
    required int userId,
  }) async {
    final conversation = await (select(
      conversations,
    )..where((row) => row.id.equals(conversationId))).getSingleOrNull();
    if (conversation == null) return;
    final isBuyer = conversation.buyerId == userId;
    if (!isBuyer && conversation.sellerId != userId) return;

    final now = DateTime.now();
    await transaction(() async {
      await (update(messages)..where(
            (row) =>
                row.conversationId.equals(conversationId) &
                row.senderId.equals(userId).not() &
                row.readAt.isNull(),
          ))
          .write(MessagesCompanion(readAt: Value(now)));
      await (update(
        conversations,
      )..where((row) => row.id.equals(conversationId))).write(
        isBuyer
            ? const ConversationsCompanion(buyerUnread: Value(0))
            : const ConversationsCompanion(sellerUnread: Value(0)),
      );
    });
  }

  Future<void> deleteForMe({
    required int conversationId,
    required int userId,
  }) async {
    final conversation = await (select(
      conversations,
    )..where((row) => row.id.equals(conversationId))).getSingleOrNull();
    if (conversation == null) return;
    final isBuyer = conversation.buyerId == userId;
    if (!isBuyer && conversation.sellerId != userId) return;

    final now = DateTime.now();
    await (update(
      conversations,
    )..where((row) => row.id.equals(conversationId))).write(
      isBuyer
          ? ConversationsCompanion(buyerDeletedAt: Value(now))
          : ConversationsCompanion(sellerDeletedAt: Value(now)),
    );

    final after = await (select(
      conversations,
    )..where((row) => row.id.equals(conversationId))).getSingleOrNull();
    if (after != null &&
        after.buyerDeletedAt != null &&
        after.sellerDeletedAt != null) {
      await (delete(
        conversations,
      )..where((row) => row.id.equals(conversationId))).go();
    }
  }

  Future<void> blockConversation({
    required int conversationId,
    required int userId,
  }) async {
    final changed =
        await (update(conversations)..where(
              (row) =>
                  row.id.equals(conversationId) &
                  (row.buyerId.equals(userId) | row.sellerId.equals(userId)),
            ))
            .write(ConversationsCompanion(blockedById: Value(userId)));
    if (changed == 0) {
      throw const ChatFailure('This conversation no longer exists.');
    }
  }

  Future<void> unblockConversation({
    required int conversationId,
    required int userId,
  }) async {
    await (update(conversations)..where(
          (row) =>
              row.id.equals(conversationId) & row.blockedById.equals(userId),
        ))
        .write(const ConversationsCompanion(blockedById: Value(null)));
  }

  Future<void> reportConversation({
    required int conversationId,
    required int reporterId,
    required String reason,
  }) async {
    final conversation = await (select(
      conversations,
    )..where((row) => row.id.equals(conversationId))).getSingleOrNull();
    if (conversation == null) {
      throw const ChatFailure('This conversation no longer exists.');
    }
    if (conversation.buyerId != reporterId &&
        conversation.sellerId != reporterId) {
      throw const ChatFailure('You are not part of this conversation.');
    }

    final clean = reason.trim();
    await into(reports).insert(
      ReportsCompanion.insert(
        listingId: conversation.listingId,
        reporterId: reporterId,
        reason: clean.isEmpty ? 'Reported from chat' : clean,
        note: Value('Conversation #$conversationId'),
        createdAt: DateTime.now(),
      ),
    );
  }

  ChatConversation _mapConversation(
    Conversation row,
    ListingRow listing,
    User buyer,
    User seller,
    int viewerId,
  ) {
    final viewerIsBuyer = row.buyerId == viewerId;
    final other = viewerIsBuyer ? seller : buyer;
    return ChatConversation(
      id: row.id,
      listingId: row.listingId,
      buyerId: row.buyerId,
      sellerId: row.sellerId,
      viewerId: viewerId,
      otherUserId: other.id,
      otherUserName: other.name,
      otherUserEmail: other.email,
      otherUserAvatarPath: other.avatarPath,
      createdAt: row.createdAt,
      lastMessageAt: row.lastMessageAt,
      lastMessageBody: row.lastMessageBody,
      lastMessageSenderId: row.lastMessageSenderId,
      unreadCount: viewerIsBuyer ? row.buyerUnread : row.sellerUnread,
      blockedById: row.blockedById,
      buyerDeletedAt: row.buyerDeletedAt,
      sellerDeletedAt: row.sellerDeletedAt,
      listingTitle: listing.title,
      listingCoverPath: listing.coverPhotoPath,
      listingKind: listing.kind,
    );
  }

  ChatMessage _mapMessage(Message row) {
    return ChatMessage(
      id: row.id,
      conversationId: row.conversationId,
      senderId: row.senderId,
      body: row.body,
      createdAt: row.createdAt,
      readAt: row.readAt,
    );
  }
}

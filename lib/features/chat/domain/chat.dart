import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// One message inside a local conversation.
@immutable
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.body,
    required this.createdAt,
    this.readAt,
  });

  final int id;
  final int conversationId;
  final int senderId;
  final String body;
  final DateTime createdAt;
  final DateTime? readAt;

  bool get isRead => readAt != null;

  bool isMine(int viewerId) => senderId == viewerId;

  String get timeLabel => DateFormat('h:mm a').format(createdAt);

  /// The delivery line shown beneath the newest messages I sent.
  String get deliveryLabel => isRead ? 'Read' : 'Sent';
}

/// A thread plus everything the list needs to render one row.
///
/// [viewerId] is the signed-in account, so getters never need the UI to know
/// whether this person is the buyer or the seller.
@immutable
class ChatConversation {
  const ChatConversation({
    required this.id,
    required this.listingId,
    required this.buyerId,
    required this.sellerId,
    required this.viewerId,
    required this.otherUserId,
    required this.otherUserName,
    required this.otherUserEmail,
    required this.createdAt,
    required this.lastMessageAt,
    required this.unreadCount,
    this.otherUserAvatarPath,
    this.lastMessageBody,
    this.lastMessageSenderId,
    this.blockedById,
    this.buyerDeletedAt,
    this.sellerDeletedAt,
    this.listingTitle = '',
    this.listingCoverPath,
    this.listingKind = 'sell',
  });

  final int id;
  final int listingId;
  final int buyerId;
  final int sellerId;
  final int viewerId;
  final int otherUserId;
  final String otherUserName;
  final String otherUserEmail;
  final String? otherUserAvatarPath;
  final DateTime createdAt;
  final DateTime lastMessageAt;
  final String? lastMessageBody;
  final int? lastMessageSenderId;
  final int unreadCount;
  final int? blockedById;
  final DateTime? buyerDeletedAt;
  final DateTime? sellerDeletedAt;
  final String listingTitle;
  final String? listingCoverPath;
  final String listingKind;

  bool get isSell => listingKind != 'care';
  bool get isBlocked => blockedById != null;
  bool get blockedByMe => blockedById == viewerId;
  bool get readOnly => isBlocked;
  bool get hasUnread => unreadCount > 0;

  /// Short, safe preview for the list and unread badge tooltips.
  String get lastMessagePreview {
    final body = lastMessageBody?.trim();
    if (body == null || body.isEmpty) return 'No messages yet';
    final prefix = lastMessageSenderId == viewerId ? 'You: ' : '';
    return '$prefix$body';
  }

  /// Nickname used by the typing indicator and empty state.
  String get otherFirstName {
    final parts = otherUserName.trim().split(RegExp(r'\s+'));
    return parts.isEmpty || parts.first.isEmpty ? 'They' : parts.first;
  }

  String get otherInitials {
    final parts = otherUserName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }

  /// Today / Yesterday / a short date, used in the chat list.
  String get lastActivityLabel {
    final now = DateTime.now();
    final today = DateUtils.dateOnly(now);
    final day = DateUtils.dateOnly(lastMessageAt);
    if (day == today) return DateFormat('h:mm a').format(lastMessageAt);
    if (day == today.subtract(const Duration(days: 1))) return 'Yesterday';
    if (today.difference(day).inDays < 7) {
      return DateFormat('EEE').format(lastMessageAt);
    }
    return DateFormat('d MMM').format(lastMessageAt);
  }

  ChatConversation copyWith({
    int? unreadCount,
    String? lastMessageBody,
    int? lastMessageSenderId,
    int? blockedById,
    bool clearBlock = false,
  }) {
    return ChatConversation(
      id: id,
      listingId: listingId,
      buyerId: buyerId,
      sellerId: sellerId,
      viewerId: viewerId,
      otherUserId: otherUserId,
      otherUserName: otherUserName,
      otherUserEmail: otherUserEmail,
      otherUserAvatarPath: otherUserAvatarPath,
      createdAt: createdAt,
      lastMessageAt: lastMessageAt,
      lastMessageBody: lastMessageBody ?? this.lastMessageBody,
      lastMessageSenderId: lastMessageSenderId ?? this.lastMessageSenderId,
      unreadCount: unreadCount ?? this.unreadCount,
      blockedById: clearBlock ? null : (blockedById ?? this.blockedById),
      buyerDeletedAt: buyerDeletedAt,
      sellerDeletedAt: sellerDeletedAt,
      listingTitle: listingTitle,
      listingCoverPath: listingCoverPath,
      listingKind: listingKind,
    );
  }
}

/// A recoverable chat problem with a message safe to show in the UI.
class ChatFailure implements Exception {
  const ChatFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

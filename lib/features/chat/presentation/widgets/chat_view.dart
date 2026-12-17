import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/media_image.dart';
import '../../../auth/domain/auth_user.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../../domain/chat.dart';
import '../controllers/chat_providers.dart';

/// The message pane. Used as a full screen on compact layouts and as the
/// right-hand pane of the expanded master-detail layout.
class ChatView extends ConsumerStatefulWidget {
  const ChatView({
    super.key,
    required this.conversationId,
    this.showBack = false,
    this.onClosed,
  });

  final int conversationId;
  final bool showBack;
  final VoidCallback? onClosed;

  @override
  ConsumerState<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends ConsumerState<ChatView> {
  final TextEditingController _input = TextEditingController();
  final FocusNode _focus = FocusNode();
  final ScrollController _scroll = ScrollController();
  bool _sending = false;
  int _lastMessageCount = -1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _markRead());
  }

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _markRead() {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    ref
        .read(chatRepositoryProvider)
        .markRead(conversationId: widget.conversationId, userId: user.id)
        .catchError((_) {});
  }

  void _scheduleScroll(int messageCount) {
    if (messageCount == _lastMessageCount) return;
    _lastMessageCount = messageCount;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _send(ChatConversation conversation, int userId) async {
    final body = _input.text.trim();
    if (body.isEmpty || _sending || conversation.readOnly) return;

    setState(() => _sending = true);
    try {
      await ref
          .read(chatActionsProvider)
          .send(conversation: conversation, senderId: userId, body: body);
      if (!mounted) return;
      _input.clear();
      _focus.requestFocus();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('$error'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _report(ChatConversation conversation) async {
    final reason = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.sm,
                AppSpacing.xl,
                AppSpacing.sm,
              ),
              child: Text(
                'Report this conversation',
                style: Theme.of(sheetContext).textTheme.titleMedium,
              ),
            ),
            for (final reason in const [
              'Spam or a scam',
              'Harassment or threats',
              'Something else',
            ])
              ListTile(
                title: Text(reason),
                trailing: const Icon(LucideIcons.chevronRight, size: 18),
                onTap: () => Navigator.of(sheetContext).pop(reason),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.sm,
                AppSpacing.xl,
                AppSpacing.lg,
              ),
              child: Text(
                'This is a local mock. Reports are saved on this device only.',
                style: Theme.of(sheetContext).textTheme.bodySmall?.copyWith(
                  color: Theme.of(sheetContext).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (reason == null || !mounted) return;

    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    try {
      await ref
          .read(chatRepositoryProvider)
          .reportConversation(
            conversationId: conversation.id,
            reporterId: user.id,
            reason: reason,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Report saved on this device. Nobody was contacted.'),
          ),
        );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save the report.')),
      );
    }
  }

  Future<void> _setBlocked(ChatConversation conversation, bool blocked) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    final repository = ref.read(chatRepositoryProvider);
    try {
      if (blocked) {
        await repository.blockConversation(
          conversationId: conversation.id,
          userId: user.id,
        );
      } else {
        await repository.unblockConversation(
          conversationId: conversation.id,
          userId: user.id,
        );
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(blocked ? 'User blocked.' : 'User unblocked.'),
          ),
        );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update this conversation.')),
      );
    }
  }

  Future<void> _delete(ChatConversation conversation) async {
    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete this conversation?'),
        content: Text(
          'It disappears from your chat list. ${conversation.otherUserName} '
          'keeps their copy.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep it'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    try {
      await ref
          .read(chatRepositoryProvider)
          .deleteForMe(conversationId: conversation.id, userId: user.id);
      if (!mounted) return;
      if (widget.onClosed != null) {
        widget.onClosed!();
      } else if (context.canPop()) {
        context.pop();
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not delete this conversation.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final conversationAsync = ref.watch(
      chatConversationProvider(widget.conversationId),
    );
    final messagesAsync = ref.watch(
      chatMessagesProvider(widget.conversationId),
    );
    final user = ref.watch(
      sessionControllerProvider.select((session) => session.user),
    );
    final typing = ref.watch(chatTypingProvider(widget.conversationId));

    ref.listen(chatMessagesProvider(widget.conversationId), (_, next) {
      final messages = next.value;
      if (messages == null) return;
      if (messages.any(
        (message) => message.senderId != user?.id && !message.isRead,
      )) {
        _markRead();
      }
      _scheduleScroll(messages.length);
    });

    if (messagesAsync.value case final messages?) {
      _scheduleScroll(messages.length);
    }

    return conversationAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => AppErrorState(
        message: 'This conversation could not be read.',
        onRetry: () =>
            ref.invalidate(chatConversationProvider(widget.conversationId)),
      ),
      data: (conversation) {
        if (conversation == null) {
          return AppEmptyState(
            icon: LucideIcons.messageCircle,
            title: 'This conversation is gone',
            message:
                'It was deleted from your side. Start again from the listing '
                'or care offer whenever you need to.',
            action: OutlinedButton.icon(
              onPressed: () => context.go(AppRoutes.chats),
              icon: const Icon(LucideIcons.messageCircle, size: 18),
              label: const Text('Back to Chats'),
            ),
          );
        }
        if (user == null) {
          return const AppEmptyState(
            icon: LucideIcons.lock,
            title: 'Sign in to chat',
            message: 'Conversations belong to the account that started them.',
          );
        }

        final messages = messagesAsync.value ?? const <ChatMessage>[];
        return Column(
          children: [
            _ChatHeader(
              conversation: conversation,
              user: user,
              showBack: widget.showBack,
              onBack: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRoutes.chats);
                }
              },
              onBlock: () =>
                  _setBlocked(conversation, !conversation.blockedByMe),
              onReport: () => _report(conversation),
              onDelete: () => _delete(conversation),
            ),
            _ListingChip(conversation: conversation),
            Expanded(
              child: messagesAsync.hasError
                  ? AppErrorState(
                      message: 'Messages could not be read.',
                      onRetry: () => ref.invalidate(
                        chatMessagesProvider(widget.conversationId),
                      ),
                    )
                  : messagesAsync.isLoading && messages.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : _MessageList(
                      scroll: _scroll,
                      conversation: conversation,
                      user: user,
                      messages: messages,
                      typing: typing,
                    ),
            ),
            if (conversation.readOnly)
              _ReadOnlyBar(
                conversation: conversation,
                onUnblock: conversation.blockedByMe
                    ? () => _setBlocked(conversation, false)
                    : null,
              )
            else
              _Composer(
                controller: _input,
                focus: _focus,
                conversation: conversation,
                sending: _sending,
                onChanged: () => setState(() {}),
                onSend: () => _send(conversation, user.id),
              ),
          ],
        );
      },
    );
  }
}

class _ChatHeader extends StatelessWidget {
  const _ChatHeader({
    required this.conversation,
    required this.user,
    required this.showBack,
    required this.onBack,
    required this.onBlock,
    required this.onReport,
    required this.onDelete,
  });

  final ChatConversation conversation;
  final AuthUser user;
  final bool showBack;
  final VoidCallback onBack;
  final VoidCallback onBlock;
  final VoidCallback onReport;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          if (showBack)
            IconButton(
              tooltip: 'Back',
              onPressed: onBack,
              icon: const Icon(LucideIcons.arrowLeft, size: 21),
            ),
          AppAvatar(
            initials: conversation.otherInitials,
            imagePath: conversation.otherUserAvatarPath,
            size: 40,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  conversation.otherUserName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  conversation.isSell
                      ? 'About a sale listing'
                      : 'About a care request',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Tooltip(
            message: 'Sending as ${user.name}',
            child: AppAvatar(
              initials: user.initials,
              imagePath: user.avatarPath,
              size: 28,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          PopupMenuButton<String>(
            tooltip: 'Conversation actions',
            icon: const Icon(LucideIcons.ellipsis, size: 20),
            onSelected: (value) {
              switch (value) {
                case 'block':
                  onBlock();
                case 'unblock':
                  onBlock();
                case 'report':
                  onReport();
                case 'delete':
                  onDelete();
              }
            },
            itemBuilder: (context) => [
              if (!conversation.isBlocked)
                const PopupMenuItem(value: 'block', child: Text('Block user')),
              if (conversation.blockedByMe)
                const PopupMenuItem(
                  value: 'unblock',
                  child: Text('Unblock user'),
                ),
              const PopupMenuItem(
                value: 'report',
                child: Text('Report conversation'),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Text('Delete conversation'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ListingChip extends StatelessWidget {
  const _ListingChip({required this.conversation});

  final ChatConversation conversation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.xs,
      ),
      child: Material(
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.card,
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => context.push(AppRoutes.listing(conversation.listingId)),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Row(
              children: [
                AppImage(
                  path: conversation.listingCoverPath,
                  width: 38,
                  height: 38,
                  borderRadius: AppRadius.smRadius,
                  cacheWidth: 120,
                  fallbackSize: 16,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        conversation.isSell ? 'Sale listing' : 'Care request',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        conversation.listingTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                    ],
                  ),
                ),
                const Icon(LucideIcons.chevronRight, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({
    required this.scroll,
    required this.conversation,
    required this.user,
    required this.messages,
    required this.typing,
  });

  final ScrollController scroll;
  final ChatConversation conversation;
  final AuthUser user;
  final List<ChatMessage> messages;
  final bool typing;

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return AppEmptyState(
        icon: LucideIcons.messageCircle,
        title: 'Say hello to ${conversation.otherFirstName}',
        message:
            'Ask about ${conversation.listingTitle.toLowerCase()}, or share '
            'what you need. Messages stay on this device.',
        compact: true,
      );
    }

    final lastMine = messages
        .where((message) => message.isMine(user.id))
        .fold<ChatMessage?>(null, (_, message) => message);
    final items = <Widget>[];
    DateTime? lastDay;
    for (final message in messages) {
      final day = DateUtils.dateOnly(message.createdAt);
      if (lastDay == null || day != lastDay) {
        items.add(_DateSeparator(day: day));
        lastDay = day;
      }
      items.add(
        _MessageBubble(
          message: message,
          mine: message.isMine(user.id),
          showDelivery: lastMine?.id == message.id,
        ),
      );
    }
    if (typing) items.add(_TypingBubble(name: conversation.otherFirstName));

    return ListView.builder(
      controller: scroll,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.md,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => items[index],
    );
  }
}

class _DateSeparator extends StatelessWidget {
  const _DateSeparator({required this.day});

  final DateTime day;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateUtils.dateOnly(DateTime.now());
    final label = day == now
        ? 'Today'
        : day == now.subtract(const Duration(days: 1))
        ? 'Yesterday'
        : DateFormat('d MMMM yyyy').format(day);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        children: [
          Expanded(child: Divider(color: theme.colorScheme.outlineVariant)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: Divider(color: theme.colorScheme.outlineVariant)),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.mine,
    required this.showDelivery,
  });

  final ChatMessage message;
  final bool mine;
  final bool showDelivery;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final maxWidth = MediaQuery.sizeOf(context).width * 0.78;
    final foreground = mine
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSurface;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: maxWidth.clamp(220, 560).toDouble(),
        ),
        margin: EdgeInsets.only(
          left: mine ? AppSpacing.xxl : 0,
          right: mine ? 0 : AppSpacing.xxl,
          bottom: AppSpacing.xs + 2,
        ),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md + 2,
          AppSpacing.sm + 2,
          AppSpacing.md + 2,
          AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: mine
              ? theme.colorScheme.primary
              : theme.colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(AppRadius.l),
            topRight: const Radius.circular(AppRadius.l),
            bottomLeft: Radius.circular(mine ? AppRadius.l : AppRadius.xs),
            bottomRight: Radius.circular(mine ? AppRadius.xs : AppRadius.l),
          ),
          border: mine
              ? null
              : Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: mine
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message.body,
              style: theme.textTheme.bodyMedium?.copyWith(color: foreground),
            ),
            const SizedBox(height: AppSpacing.xxs + 2),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.timeLabel,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: foreground.withValues(alpha: 0.72),
                  ),
                ),
                if (mine && showDelivery) ...[
                  const SizedBox(width: AppSpacing.xs),
                  Icon(
                    message.isRead ? LucideIcons.checkCheck : LucideIcons.check,
                    size: 13,
                    color: foreground.withValues(alpha: 0.78),
                  ),
                  const SizedBox(width: 2),
                  Text(
                    message.deliveryLabel,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: foreground.withValues(alpha: 0.78),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHigh,
          borderRadius: AppRadius.pillBorder,
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              '$name is typing…',
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.focus,
    required this.conversation,
    required this.sending,
    required this.onChanged,
    required this.onSend,
  });

  final TextEditingController controller;
  final FocusNode focus;
  final ChatConversation conversation;
  final bool sending;
  final VoidCallback onChanged;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final canSend = !sending && controller.text.trim().isNotEmpty;
    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          border: Border(
            top: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.sm,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: TextField(
                key: const Key('chat-input'),
                controller: controller,
                focusNode: focus,
                minLines: 1,
                maxLines: 5,
                maxLength: 1000,
                textInputAction: TextInputAction.newline,
                keyboardType: TextInputType.multiline,
                buildCounter: (
                  _, {
                  required currentLength,
                  required isFocused,
                  maxLength,
                }) => null,
                decoration: InputDecoration(
                  hintText: 'Message ${conversation.otherFirstName}…',
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                ),
                onChanged: (_) => onChanged(),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            IconButton.filled(
              key: const Key('chat-send'),
              tooltip: 'Send',
              onPressed: canSend ? onSend : null,
              icon: sending
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(LucideIcons.send, size: 19),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReadOnlyBar extends StatelessWidget {
  const _ReadOnlyBar({required this.conversation, this.onUnblock});

  final ChatConversation conversation;
  final VoidCallback? onUnblock;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          border: Border(
            top: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.md,
        ),
        child: Row(
          children: [
            Icon(
              LucideIcons.lock,
              size: 18,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                conversation.blockedByMe
                    ? 'You blocked this user. This conversation is read-only.'
                    : 'This conversation is read-only.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            if (onUnblock != null)
              TextButton(onPressed: onUnblock, child: const Text('Unblock')),
          ],
        ),
      ),
    );
  }
}

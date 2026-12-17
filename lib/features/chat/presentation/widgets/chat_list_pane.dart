import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/media_image.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../../../auth/domain/auth_user.dart';
import '../../domain/chat.dart';
import '../controllers/chat_providers.dart';

/// The scrollable thread list. Reused by the compact Chats tab and the left
/// pane of the expanded master-detail layout.
class ChatListPane extends ConsumerWidget {
  const ChatListPane({
    super.key,
    required this.onOpen,
    this.selectedId,
    this.showHeader = true,
  });

  final ValueChanged<ChatConversation> onOpen;
  final int? selectedId;
  final bool showHeader;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(chatConversationsProvider);
    final user = ref.watch(
      sessionControllerProvider.select((session) => session.user),
    );
    final unread =
        async.value?.fold<int>(0, (sum, chat) => sum + chat.unreadCount) ?? 0;

    return Column(
      children: [
        if (showHeader) _ChatsHeader(user: user, unread: unread),
        Expanded(
          child: async.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: SkeletonList(rows: 5),
            ),
            error: (_, _) => AppErrorState(
              message:
                  'Conversations could not be read from the local database.',
              onRetry: () => ref.invalidate(chatConversationsProvider),
            ),
            data: (conversations) {
              if (conversations.isEmpty) {
                return const AppEmptyState(
                  icon: LucideIcons.messageCircle,
                  title: 'No conversations yet',
                  message:
                      'Start a conversation from any listing or care offer. '
                      'Every thread stays tied to the animal you asked about.',
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                itemCount: conversations.length,
                separatorBuilder: (_, _) => const Divider(indent: 76),
                itemBuilder: (context, index) {
                  final conversation = conversations[index];
                  return _ChatTile(
                    key: ValueKey('chat-tile-${conversation.id}'),
                    chat: conversation,
                    selected: conversation.id == selectedId,
                    onTap: () => onOpen(conversation),
                    onDelete: () => _delete(context, ref, conversation),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    ChatConversation conversation,
  ) async {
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
    if (confirmed != true) return;

    final user = ref.read(sessionControllerProvider).user;
    if (user == null) return;
    try {
      await ref
          .read(chatRepositoryProvider)
          .deleteForMe(conversationId: conversation.id, userId: user.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Conversation removed from your list.')),
        );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not delete this conversation.')),
      );
    }
  }
}

class _ChatsHeader extends StatelessWidget {
  const _ChatsHeader({required this.user, required this.unread});

  final AuthUser? user;
  final int unread;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          AppAvatar(
            initials: user?.initials ?? '?',
            imagePath: user?.avatarPath,
            size: 38,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Chats', style: theme.textTheme.titleLarge),
                const SizedBox(height: 2),
                Text(
                  user == null ? 'Not signed in' : 'Sending as ${user!.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (unread > 0)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: AppRadius.pillBorder,
              ),
              child: Text(
                '$unread unread',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A tiny structural alias so the header does not import the auth domain.
typedef AuthUserSummary = ({String name, String initials, String? avatarPath});

class _ChatTile extends StatelessWidget {
  const _ChatTile({
    super.key,
    required this.chat,
    required this.selected,
    required this.onTap,
    required this.onDelete,
  });

  final ChatConversation chat;
  final bool selected;
  final VoidCallback onTap;
  final Future<void> Function() onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dismissible(
      key: ValueKey('dismiss-chat-${chat.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        color: theme.colorScheme.errorContainer,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.xl),
        child: Icon(
          LucideIcons.trash2,
          color: theme.colorScheme.onErrorContainer,
          size: 20,
        ),
      ),
      // Returning false keeps the row in place; the drift stream removes it
      // only after the delete row lands, so Dismissible never desyncs.
      confirmDismiss: (_) async {
        await onDelete();
        return false;
      },
      child: Material(
        color: selected
            ? theme.colorScheme.primaryContainer.withValues(alpha: 0.55)
            : Colors.transparent,
        child: InkWell(
          onTap: onTap,
          onLongPress: () => onDelete(),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.md,
            ),
            child: Row(
              children: [
                AppAvatar(
                  initials: chat.otherInitials,
                  imagePath: chat.otherUserAvatarPath,
                  size: 46,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              chat.otherUserName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            chat.lastActivityLabel,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: chat.hasUnread
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurfaceVariant,
                              fontWeight: chat.hasUnread
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(
                            chat.isSell
                                ? LucideIcons.tag
                                : LucideIcons.heartHandshake,
                            size: 12,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(
                            child: Text(
                              chat.listingTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              chat.lastMessagePreview,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: chat.hasUnread
                                    ? theme.colorScheme.onSurface
                                    : theme.colorScheme.onSurfaceVariant,
                                fontWeight: chat.hasUnread
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                          ),
                          if (chat.hasUnread) ...[
                            const SizedBox(width: AppSpacing.sm),
                            _UnreadBadge(count: chat.unreadCount),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                AppImage(
                  path: chat.listingCoverPath,
                  width: 46,
                  height: 46,
                  borderRadius: AppRadius.smRadius,
                  cacheWidth: 140,
                  fallbackSize: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UnreadBadge extends StatelessWidget {
  const _UnreadBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: AppRadius.pillBorder,
      ),
      alignment: Alignment.center,
      child: Text(
        count > 9 ? '9+' : '$count',
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

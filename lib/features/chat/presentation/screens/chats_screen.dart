import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_spacing.dart';
import '../controllers/chat_providers.dart';
import '../widgets/chat_list_pane.dart';
import '../widgets/chat_view.dart';

/// Expanded layout: list on the left, open thread on the right. Compact
/// layouts push [ChatScreen] instead.
class ChatsScreen extends ConsumerStatefulWidget {
  const ChatsScreen({super.key});

  @override
  ConsumerState<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends ConsumerState<ChatsScreen> {
  int? _selectedId;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final expanded = constraints.maxWidth >= 900;
        if (!expanded) {
          return Scaffold(
            body: SafeArea(
              child: ChatListPane(
                onOpen: (conversation) =>
                    context.push(AppRoutes.chat(conversation.id)),
              ),
            ),
          );
        }

        final conversations =
            ref.watch(chatConversationsProvider).value ?? const [];
        final selected = conversations.any((chat) => chat.id == _selectedId)
            ? _selectedId
            : conversations.isEmpty
            ? null
            : conversations.first.id;

        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                SizedBox(
                  width: 380,
                  child: ChatListPane(
                    selectedId: selected,
                    onOpen: (conversation) =>
                        setState(() => _selectedId = conversation.id),
                  ),
                ),
                VerticalDivider(
                  width: 1,
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                Expanded(
                  child: selected == null
                      ? const _NoThreadPane()
                      : ChatView(
                          key: ValueKey('chat-pane-$selected'),
                          conversationId: selected,
                          onClosed: () => setState(() => _selectedId = null),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NoThreadPane extends StatelessWidget {
  const _NoThreadPane();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 320),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                LucideIcons.messageCircle,
                size: 28,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Choose a conversation',
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Pick a thread on the left to read and reply.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compact full-screen chat used by the router and the compact list.
class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key, required this.conversationId});

  final int conversationId;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  late int _selectedId = widget.conversationId;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 900) {
          return Scaffold(
            body: SafeArea(
              child: ChatView(conversationId: _selectedId, showBack: true),
            ),
          );
        }

        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                SizedBox(
                  width: 380,
                  child: ChatListPane(
                    selectedId: _selectedId,
                    onOpen: (conversation) =>
                        setState(() => _selectedId = conversation.id),
                  ),
                ),
                VerticalDivider(
                  width: 1,
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                Expanded(
                  child: ChatView(
                    key: ValueKey('chat-pane-$_selectedId'),
                    conversationId: _selectedId,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

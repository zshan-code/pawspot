import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/skeleton.dart';
import '../../../auth/domain/auth_user.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';

/// Opens the account switcher as a bottom sheet.
Future<void> showAccountSwitcherSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => const AccountSwitcherSheet(),
  );
}

/// Lists up to three recently used accounts. Switching uses a token in secure
/// storage — the password is never requested again.
class AccountSwitcherSheet extends ConsumerStatefulWidget {
  const AccountSwitcherSheet({super.key});

  @override
  ConsumerState<AccountSwitcherSheet> createState() =>
      _AccountSwitcherSheetState();
}

class _AccountSwitcherSheetState extends ConsumerState<AccountSwitcherSheet> {
  int? _busyUserId;
  String? _error;

  Future<void> _switchTo(SavedAccount account) async {
    if (_busyUserId != null) return;
    if (account.isCurrent) {
      final router = GoRouter.of(context);
      Navigator.of(context).pop();
      router.go('/chats');
      return;
    }
    final router = GoRouter.of(context);
    setState(() {
      _busyUserId = account.user.id;
      _error = null;
    });
    try {
      await ref
          .read(sessionControllerProvider.notifier)
          .switchAccount(account.user.id);
      unawaited(HapticFeedback.selectionClick());
      if (!mounted) return;
      Navigator.of(context).pop();
      router.go('/chats');
    } on AuthFailure catch (failure) {
      if (!mounted) return;
      setState(() {
        _error = failure.message;
        _busyUserId = null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not switch accounts. Please try again.';
        _busyUserId = null;
      });
    }
  }

  Future<void> _remove(SavedAccount account) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove this account?'),
        content: Text(
          account.isCurrent
              ? '${account.user.name} will be removed from this device and you '
                    'will be signed out. You will need the password to add them '
                    'again.'
              : '${account.user.name} will be removed from this device. You will '
                    'need the password to add them again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final router = GoRouter.of(context);
    setState(() {
      _busyUserId = account.user.id;
      _error = null;
    });
    try {
      await ref
          .read(sessionControllerProvider.notifier)
          .removeSavedAccount(account.user.id);
      unawaited(HapticFeedback.mediumImpact());
      if (!mounted) return;
      if (account.isCurrent) {
        Navigator.of(context).pop();
        router.go('/login');
      } else {
        setState(() => _busyUserId = null);
      }
    } on AuthFailure catch (failure) {
      if (!mounted) return;
      setState(() {
        _error = failure.message;
        _busyUserId = null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not remove this account. Please try again.';
        _busyUserId = null;
      });
    }
  }

  void _addAnother() {
    final router = GoRouter.of(context);
    Navigator.of(context).pop();
    router.push('/login?add=1');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accounts = ref.watch(savedAccountsProvider);
    final maxHeight = MediaQuery.sizeOf(context).height * 0.78;

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.sm,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Your accounts',
                      style: theme.textTheme.headlineSmall,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    tooltip: 'Close',
                    icon: const Icon(LucideIcons.x, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Switch instantly. Your password stays out of it.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Flexible(
                child: accounts.when(
                  loading: () =>
                      const SingleChildScrollView(child: SkeletonList(rows: 2)),
                  error: (_, _) => AppErrorState(
                    message: 'We could not read the saved accounts.',
                    onRetry: () => ref.invalidate(savedAccountsProvider),
                  ),
                  data: (list) => ListView.separated(
                    shrinkWrap: true,
                    itemCount: list.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final account = list[index];
                      return _AccountRow(
                        account: account,
                        busy: _busyUserId == account.user.id,
                        onTap: () => _switchTo(account),
                        onRemove: () => _remove(account),
                      );
                    },
                  ),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.md),
                FormErrorBanner(message: _error!),
              ],
              const SizedBox(height: AppSpacing.lg),
              OutlinedButton.icon(
                onPressed: _addAnother,
                icon: const Icon(LucideIcons.plus, size: 18),
                label: const Text('Add another account'),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Icon(
                    LucideIcons.lock,
                    size: 13,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(
                    child: Text(
                      'Up to three accounts are kept on this device.',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({
    required this.account,
    required this.busy,
    required this.onTap,
    required this.onRemove,
  });

  final SavedAccount account;
  final bool busy;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: account.isCurrent
          ? theme.colorScheme.surfaceContainerLow
          : theme.colorScheme.surface,
      borderRadius: AppRadius.card,
      child: InkWell(
        onTap: busy ? null : onTap,
        borderRadius: AppRadius.card,
        child: Container(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.xs,
            AppSpacing.md,
          ),
          decoration: BoxDecoration(
            borderRadius: AppRadius.card,
            border: Border.all(
              color: account.isCurrent
                  ? theme.colorScheme.primary.withValues(alpha: 0.45)
                  : theme.colorScheme.outlineVariant,
            ),
          ),
          child: Row(
            children: [
              AppAvatar(
                initials: account.user.initials,
                imagePath: account.user.avatarPath,
                size: 42,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            account.user.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall,
                          ),
                        ),
                        if (account.isCurrent) ...[
                          const SizedBox(width: AppSpacing.sm),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primaryContainer,
                              borderRadius: AppRadius.pillBorder,
                            ),
                            child: Text(
                              'Current',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      account.user.email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (busy)
                const Padding(
                  padding: EdgeInsets.all(AppSpacing.md),
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              else
                IconButton(
                  onPressed: onRemove,
                  tooltip: 'Remove from this device',
                  icon: const Icon(LucideIcons.trash2, size: 18),
                  iconSize: 18,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

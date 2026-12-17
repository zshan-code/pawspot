import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';
import '../widgets/account_switcher_sheet.dart';

/// Account overview: identity, account switching, settings and sign-out.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text(
          'This account stays on your device. You can switch back from the '
          'login screen or add another account, without re-entering a password.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Stay'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(sessionControllerProvider.notifier).signOut();
    unawaited(HapticFeedback.selectionClick());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = ref.watch(
      sessionControllerProvider.select((session) => session.user),
    );
    if (user == null) return const SizedBox.shrink();

    final joined = DateFormat('MMMM yyyy').format(user.createdAt);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () => context.push(AppRoutes.settings),
            tooltip: 'Settings',
            icon: const Icon(LucideIcons.settings, size: 21),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.sm,
                AppSpacing.xl,
                AppSpacing.xxl,
              ),
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: AppRadius.card,
                    border: Border.all(color: theme.colorScheme.outlineVariant),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppAvatar(
                            initials: user.initials,
                            imagePath: user.avatarPath,
                            size: 68,
                          ),
                          const SizedBox(width: AppSpacing.lg),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.name,
                                  style: theme.textTheme.headlineSmall,
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  user.email,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xxs),
                                Text(
                                  user.phone,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Divider(color: theme.colorScheme.outlineVariant),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Icon(
                            LucideIcons.lock,
                            size: 14,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              'Signed in on this device',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                          Text(
                            'Since $joined',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                const AppEyebrow('Account'),
                const SizedBox(height: AppSpacing.sm),
                _MenuCard(
                  children: [
                    ListTile(
                      leading: const Icon(LucideIcons.users, size: 20),
                      title: const Text('Switch account'),
                      subtitle: const Text('Add or change the active account'),
                      trailing: const Icon(LucideIcons.chevronRight, size: 18),
                      onTap: () => showAccountSwitcherSheet(context),
                    ),
                    const Divider(indent: 56),
                    ListTile(
                      leading: const Icon(LucideIcons.settings, size: 20),
                      title: const Text('Settings'),
                      subtitle: const Text('Theme, demo data and about'),
                      trailing: const Icon(LucideIcons.chevronRight, size: 18),
                      onTap: () => context.push(AppRoutes.settings),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                const AppEyebrow('Your Pawspot'),
                const SizedBox(height: AppSpacing.sm),
                _MenuCard(
                  children: [
                    ListTile(
                      leading: const Icon(LucideIcons.tag, size: 20),
                      title: const Text('My listings'),
                      subtitle: const Text('Everything you have posted'),
                      trailing: const Icon(LucideIcons.chevronRight, size: 18),
                      onTap: () => context.push(AppRoutes.myListings),
                    ),
                    const Divider(indent: 56),
                    ListTile(
                      leading: const Icon(LucideIcons.heartHandshake, size: 20),
                      title: const Text('My care requests'),
                      subtitle: const Text('Requests and the offers on them'),
                      trailing: const Icon(LucideIcons.chevronRight, size: 18),
                      onTap: () => context.push(AppRoutes.myCareRequests),
                    ),
                    const Divider(indent: 56),
                    ListTile(
                      leading: const Icon(LucideIcons.handHeart, size: 20),
                      title: const Text('My offers'),
                      subtitle: const Text('Help you offered to give'),
                      trailing: const Icon(LucideIcons.chevronRight, size: 18),
                      onTap: () => context.push(AppRoutes.myOffers),
                    ),
                    const Divider(indent: 56),
                    ListTile(
                      leading: const Icon(LucideIcons.heart, size: 20),
                      title: const Text('Favourites'),
                      subtitle: const Text('Animals you saved to revisit'),
                      trailing: const Icon(LucideIcons.chevronRight, size: 18),
                      onTap: () => context.push(AppRoutes.favorites),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                OutlinedButton.icon(
                  onPressed: () => _confirmLogout(context, ref),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.colorScheme.onSurface,
                  ),
                  icon: const Icon(LucideIcons.logOut, size: 18),
                  label: const Text('Sign out'),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Pawspot ${AppConstants.version}  ·  Local only  ·  ${AppConstants.country}',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.card,
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/storage/app_preferences.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_states.dart';
import '../../../auth/presentation/controllers/auth_session_controller.dart';

/// Theme, demo data and app information. No hidden network toggles because
/// there is no network to toggle.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _resetting = false;

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset demo data?'),
        content: const Text(
          'This removes every account, listing, favourite and message on this '
          'phone, then restores the demo accounts. Theme and onboarding stay '
          'as they are.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _resetting = true);
    try {
      await ref.read(sessionControllerProvider.notifier).resetDemoData();
      unawaited(HapticFeedback.mediumImpact());
      if (!mounted) return;
      context.go(AppRoutes.login);
    } catch (_) {
      if (!mounted) return;
      setState(() => _resetting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not reset the local data.')),
      );
    }
  }

  void _showAbout() {
    showAboutDialog(
      context: context,
      applicationName: AppConstants.appName,
      applicationVersion: AppConstants.version,
      applicationIcon: const Padding(
        padding: EdgeInsets.all(AppSpacing.sm),
        child: AppLogo(size: 48, showWordmark: false),
      ),
      applicationLegalese: 'Made for ${AppConstants.country}. Works offline.',
      children: [
        const SizedBox(height: AppSpacing.md),
        const Text(
          'Pawspot is a local marketplace and community for animals. Every '
          'account, listing and message lives on this device, in SQLite. Nothing '
          'is uploaded.',
        ),
        const SizedBox(height: AppSpacing.md),
        const Text(
          'Typefaces: Fraunces and Inter, under the SIL Open Font License.',
        ),
        const SizedBox(height: AppSpacing.sm),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              showLicensePage(
                context: context,
                applicationName: AppConstants.appName,
                applicationVersion: AppConstants.version,
              );
            },
            child: const Text('Open source licences'),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final preferences = ref.watch(preferencesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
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
                const AppEyebrow('Appearance'),
                const SizedBox(height: AppSpacing.sm),
                _SettingsCard(
                  children: [
                    _ThemeOption(
                      label: 'System',
                      description: 'Follow this phone’s setting',
                      icon: LucideIcons.monitor,
                      selected: preferences.themeMode == ThemeMode.system,
                      onTap: () => ref
                          .read(preferencesProvider.notifier)
                          .setThemeMode(ThemeMode.system),
                    ),
                    const Divider(indent: 56),
                    _ThemeOption(
                      label: 'Light',
                      description: 'Warm paper, all day',
                      icon: LucideIcons.sun,
                      selected: preferences.themeMode == ThemeMode.light,
                      onTap: () => ref
                          .read(preferencesProvider.notifier)
                          .setThemeMode(ThemeMode.light),
                    ),
                    const Divider(indent: 56),
                    _ThemeOption(
                      label: 'Dark',
                      description: 'Low light, low glare',
                      icon: LucideIcons.moon,
                      selected: preferences.themeMode == ThemeMode.dark,
                      onTap: () => ref
                          .read(preferencesProvider.notifier)
                          .setThemeMode(ThemeMode.dark),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                const AppEyebrow('Local data'),
                const SizedBox(height: AppSpacing.sm),
                _SettingsCard(
                  children: [
                    ListTile(
                      leading: const Icon(LucideIcons.database, size: 20),
                      title: const Text('Reset demo data'),
                      subtitle: const Text(
                        'Clear accounts, listings and messages, then start fresh',
                      ),
                      trailing: _resetting
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(LucideIcons.chevronRight, size: 18),
                      enabled: !_resetting,
                      onTap: _resetting ? null : _confirmReset,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Pawspot never sends data anywhere. Removing the app removes '
                  'everything stored here.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                const AppEyebrow('About'),
                const SizedBox(height: AppSpacing.sm),
                _SettingsCard(
                  children: [
                    ListTile(
                      leading: const Icon(LucideIcons.info, size: 20),
                      title: const Text('About Pawspot'),
                      subtitle: const Text(
                        'Version, licences and the fonts we use',
                      ),
                      trailing: const Icon(LucideIcons.chevronRight, size: 18),
                      onTap: _showAbout,
                    ),
                    const Divider(indent: 56),
                    ListTile(
                      leading: const Icon(LucideIcons.wifiOff, size: 20),
                      title: const Text('Works offline'),
                      subtitle: const Text(
                        'No accounts, analytics or requests leave the phone',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
                Center(
                  child: Column(
                    children: [
                      const AppLogo(size: 40, showWordmark: false),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        'Pawspot ${AppConstants.version}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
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

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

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

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.label,
    required this.description,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String description;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: theme.textTheme.bodyLarge),
                    Text(
                      description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              AnimatedContainer(
                duration: AppDurations.fast,
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected
                      ? theme.colorScheme.primary
                      : Colors.transparent,
                  border: Border.all(
                    color: selected
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outline,
                  ),
                ),
                child: selected
                    ? Icon(
                        LucideIcons.check,
                        size: 13,
                        color: theme.colorScheme.onPrimary,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

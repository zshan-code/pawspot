import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_states.dart';

/// Shared editorial layout for login and signup.
///
/// Compact screens get one centred column. Expanded screens get a brand panel
/// and a form panel, so landscape tablets do not stretch inputs.
class AuthPageScaffold extends StatelessWidget {
  const AuthPageScaffold({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
    this.onBack,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isExpanded = constraints.maxWidth >= 900;
            if (!isExpanded) {
              return _CompactLayout(
                eyebrow: eyebrow,
                title: title,
                subtitle: subtitle,
                onBack: onBack,
                child: child,
              );
            }
            return Row(
              children: [
                const Expanded(flex: 5, child: _BrandPanel()),
                Container(
                  width: 1,
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                Expanded(
                  flex: 6,
                  child: _FormPanel(
                    eyebrow: eyebrow,
                    title: title,
                    subtitle: subtitle,
                    onBack: onBack,
                    maxWidth: 520,
                    child: child,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CompactLayout extends StatelessWidget {
  const _CompactLayout({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
    this.onBack,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return _FormPanel(
      eyebrow: eyebrow,
      title: title,
      subtitle: subtitle,
      onBack: onBack,
      maxWidth: 460,
      child: child,
    );
  }
}

class _FormPanel extends StatelessWidget {
  const _FormPanel({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.child,
    required this.maxWidth,
    this.onBack,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;
  final double maxWidth;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.lg,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (onBack != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: IconButton(
                    onPressed: onBack,
                    tooltip: 'Back',
                    icon: const Icon(LucideIcons.arrowLeft),
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.zero,
                  ),
                )
              else
                const Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.xl),
                  child: AppLogo(),
                ),
              AppEyebrow(eyebrow),
              const SizedBox(height: AppSpacing.sm),
              Text(title, style: theme.textTheme.displaySmall),
              const SizedBox(height: AppSpacing.sm),
              Text(
                subtitle,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              child,
              const SizedBox(height: AppSpacing.xl),
              Row(
                children: [
                  Icon(
                    LucideIcons.lock,
                    size: 14,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(
                    child: Text(
                      'Everything stays on this device. Pawspot works offline.',
                      style: theme.textTheme.bodySmall?.copyWith(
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

class _BrandPanel extends StatelessWidget {
  const _BrandPanel();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      color: theme.colorScheme.surfaceContainerLow,
      padding: const EdgeInsets.all(AppSpacing.xxxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppLogo(size: 52),
          const Spacer(),
          Text(
            'A quieter way to find, care for, and talk about animals.',
            style: theme.textTheme.displayMedium?.copyWith(height: 1.15),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'A local marketplace and community, made for Pakistan.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              border: Border.all(color: theme.colorScheme.outlineVariant),
              borderRadius: AppRadius.card,
            ),
            child: Row(
              children: [
                Icon(
                  LucideIcons.wifiOff,
                  size: 18,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    'No accounts in the cloud. No tracking. Works in airplane mode.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

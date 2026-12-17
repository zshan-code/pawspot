import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';

/// The three social entry points required by the brief. None of them talk to a
/// network — they explain, honestly, that the feature is not connected yet.
class SocialAuthButtons extends StatelessWidget {
  const SocialAuthButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SocialButton(
          key: const Key('social-google'),
          badge: 'G',
          label: 'Continue with Google',
          onPressed: () => showComingSoonSheet(context, provider: 'Google'),
        ),
        const SizedBox(height: AppSpacing.sm),
        _SocialButton(
          key: const Key('social-apple'),
          badgeWidget: const Icon(LucideIcons.apple, size: 18),
          label: 'Continue with Apple',
          onPressed: () => showComingSoonSheet(context, provider: 'Apple'),
        ),
        const SizedBox(height: AppSpacing.sm),
        _SocialButton(
          key: const Key('social-facebook'),
          badge: 'f',
          label: 'Continue with Facebook',
          onPressed: () => showComingSoonSheet(context, provider: 'Facebook'),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.badge,
    this.badgeWidget,
  });

  final String label;
  final VoidCallback onPressed;
  final String? badge;
  final Widget? badgeWidget;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return OutlinedButton(
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: Center(
              child:
                  badgeWidget ??
                  Text(
                    badge ?? '',
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}

/// Shows the "coming soon" bottom sheet for a social provider.
Future<void> showComingSoonSheet(
  BuildContext context, {
  required String provider,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) => _ComingSoonSheet(provider: provider),
  );
}

class _ComingSoonSheet extends StatelessWidget {
  const _ComingSoonSheet({required this.provider});

  final String provider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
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
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                LucideIcons.sparkles,
                size: 20,
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              '$provider sign-in isn’t connected yet',
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Pawspot is local-only for now, so everything stays on this phone. '
              'Use your email to sign in, or create an account in a few seconds.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Got it'),
            ),
          ],
        ),
      ),
    );
  }
}

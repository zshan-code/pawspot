import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/storage/app_preferences.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_states.dart';

/// Three short slides, shown once. Skipping is always one tap away.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _slides = [
    _SlideData(
      eyebrow: 'Sell & find',
      title: 'A good match, close to home.',
      body:
          'Post an animal with honest details and real photos. Browse by species, '
          'city and price until one feels right.',
      icon: LucideIcons.pawPrint,
      marker: '01',
    ),
    _SlideData(
      eyebrow: 'Care',
      title: 'Cover the days you can’t.',
      body:
          'Hand off feeding, walks and medicine with clear dates and a daily routine. '
          'Paid or free — you decide.',
      icon: LucideIcons.heartHandshake,
      marker: '02',
    ),
    _SlideData(
      eyebrow: 'Chat',
      title: 'Ask before you commit.',
      body:
          'Message the owner from any listing. Keep questions, photos and plans '
          'in one simple conversation.',
      icon: LucideIcons.messageCircle,
      marker: '03',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page == _slides.length - 1) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: AppDurations.medium,
      curve: Curves.easeOutCubic,
    );
  }

  void _finish() {
    ref.read(preferencesProvider.notifier).completeOnboarding();
    HapticFeedback.lightImpact();
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLast = _page == _slides.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                AppSpacing.lg,
                AppSpacing.xl,
                AppSpacing.xl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppLogo(size: 40),
                      const Spacer(),
                      TextButton(onPressed: _finish, child: const Text('Skip')),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Expanded(
                    child: PageView.builder(
                      controller: _controller,
                      itemCount: _slides.length,
                      onPageChanged: (index) {
                        HapticFeedback.selectionClick();
                        setState(() => _page = index);
                      },
                      itemBuilder: (context, index) =>
                          _Slide(data: _slides[index], total: _slides.length),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final dots = Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(
                          _slides.length,
                          (index) => AnimatedContainer(
                            duration: AppDurations.fast,
                            curve: Curves.easeOut,
                            margin: const EdgeInsets.only(right: AppSpacing.sm),
                            width: index == _page ? 24 : 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: index == _page
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.outlineVariant,
                              borderRadius: AppRadius.pillBorder,
                            ),
                          ),
                        ),
                      );
                      final button = FilledButton(
                        onPressed: _next,
                        child: AnimatedSwitcher(
                          duration: AppDurations.fast,
                          child: Text(
                            isLast ? 'Start browsing' : 'Continue',
                            key: ValueKey(isLast),
                          ),
                        ),
                      );

                      if (constraints.maxWidth < 420) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(alignment: Alignment.centerLeft, child: dots),
                            const SizedBox(height: AppSpacing.lg),
                            button,
                          ],
                        );
                      }
                      return Row(
                        children: [
                          dots,
                          const Spacer(),
                          SizedBox(width: 190, child: button),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SlideData {
  const _SlideData({
    required this.eyebrow,
    required this.title,
    required this.body,
    required this.icon,
    required this.marker,
  });

  final String eyebrow;
  final String title;
  final String body;
  final IconData icon;
  final String marker;
}

class _Slide extends StatelessWidget {
  const _Slide({required this.data, required this.total});

  final _SlideData data;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final artHeight = (constraints.maxHeight * 0.42).clamp(150.0, 300.0);
        return SingleChildScrollView(
          padding: const EdgeInsets.only(top: AppSpacing.sm),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: artHeight,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerLow,
                  borderRadius: AppRadius.card,
                  border: Border.all(color: theme.colorScheme.outlineVariant),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: AppSpacing.lg,
                      top: AppSpacing.lg,
                      child: Text(
                        '${data.marker} / 0$total',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    Center(
                      child: Container(
                        width: artHeight * 0.52,
                        height: artHeight * 0.52,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          data.icon,
                          size: artHeight * 0.22,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    Positioned(
                      right: AppSpacing.lg,
                      bottom: AppSpacing.lg,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: theme.colorScheme.outline),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              AppEyebrow(data.eyebrow),
              const SizedBox(height: AppSpacing.sm),
              Text(data.title, style: theme.textTheme.displaySmall),
              const SizedBox(height: AppSpacing.md),
              Text(
                data.body,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

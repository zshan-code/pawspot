import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../chat/presentation/controllers/chat_providers.dart';

/// The five-tab shell. Expands to a navigation rail on large screens.
class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _destinations = [
    _Destination(label: 'Home', icon: LucideIcons.house),
    _Destination(label: 'Sell', icon: LucideIcons.tag),
    _Destination(label: 'Care', icon: LucideIcons.heartHandshake),
    _Destination(label: 'Chats', icon: LucideIcons.messageCircle),
    _Destination(label: 'Profile', icon: LucideIcons.circleUserRound),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final unread = ref.watch(chatUnreadCountProvider);
    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded = constraints.maxWidth >= 900;
        if (isExpanded) {
          return Scaffold(
            body: Row(
              children: [
                SafeArea(
                  right: false,
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      border: Border(
                        right: BorderSide(
                          color: theme.colorScheme.outlineVariant,
                        ),
                      ),
                    ),
                    child: NavigationRail(
                      selectedIndex: navigationShell.currentIndex,
                      onDestinationSelected: _onSelected,
                      leading: const Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                        child: AppLogo(size: 44, showWordmark: false),
                      ),
                      destinations: [
                        for (
                          var index = 0;
                          index < _destinations.length;
                          index++
                        )
                          NavigationRailDestination(
                            icon: _destinationIcon(
                              index: index,
                              unread: unread,
                              theme: theme,
                            ),
                            selectedIcon: _destinationIcon(
                              index: index,
                              unread: unread,
                              theme: theme,
                            ),
                            label: Text(_destinations[index].label),
                          ),
                      ],
                    ),
                  ),
                ),
                Expanded(child: navigationShell),
              ],
            ),
          );
        }

        return Scaffold(
          body: navigationShell,
          bottomNavigationBar: NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: _onSelected,
            destinations: [
              for (var index = 0; index < _destinations.length; index++)
                NavigationDestination(
                  icon: _destinationIcon(
                    index: index,
                    unread: unread,
                    theme: theme,
                  ),
                  selectedIcon: _destinationIcon(
                    index: index,
                    unread: unread,
                    theme: theme,
                  ),
                  label: _destinations[index].label,
                ),
            ],
          ),
        );
      },
    );
  }

  /// The Chats destination carries the live unread total. Other tabs use the
  /// plain icon so the navigation stays calm.
  Widget _destinationIcon({
    required int index,
    required int unread,
    required ThemeData theme,
  }) {
    final icon = Icon(_destinations[index].icon);
    if (index != 3 || unread <= 0) return icon;
    return Badge(
      backgroundColor: theme.colorScheme.primary,
      textColor: theme.colorScheme.onPrimary,
      label: Text(unread > 9 ? '9+' : '$unread'),
      child: icon,
    );
  }

  void _onSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}

class _Destination {
  const _Destination({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

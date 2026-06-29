import 'package:budget_mates/app/shell/add_menu_sheet.dart';
import 'package:budget_mates/app/theme/app_spacing.dart';
import 'package:budget_mates/app/theme/app_typography.dart';
import 'package:budget_mates/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// The app shell: persistent bottom navigation with a center Add action
/// (guards 04/06). Four branches (Home, Money, Debt, Savings) flank a docked
/// FAB that opens the Add-to-household sheet. Settings is a pushed route.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const List<_Destination> _destinations = <_Destination>[
    _Destination(Icons.home_outlined, Icons.home, 'Home'),
    _Destination(
      Icons.account_balance_wallet_outlined,
      Icons.account_balance_wallet,
      'Money',
    ),
    _Destination(Icons.credit_card_outlined, Icons.credit_card, 'Debt'),
    _Destination(Icons.savings_outlined, Icons.savings, 'Savings'),
  ];

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      // Re-tapping the active tab returns to that branch's initial location.
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      body: navigationShell,
      floatingActionButton: FloatingActionButton(
        onPressed: () => AddMenuSheet.show(context),
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        shape: const CircleBorder(),
        tooltip: 'Add to household',
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: colors.surface,
        surfaceTintColor: Colors.transparent,
        shape: const CircularNotchedRectangle(),
        notchMargin: AppSpacing.sm,
        height: 64,
        padding: EdgeInsets.zero,
        child: Row(
          children: <Widget>[
            _NavItem(
              destination: _destinations[0],
              index: 0,
              onTap: _goBranch,
              currentIndex: navigationShell.currentIndex,
            ),
            _NavItem(
              destination: _destinations[1],
              index: 1,
              onTap: _goBranch,
              currentIndex: navigationShell.currentIndex,
            ),
            const SizedBox(width: 56), // docked FAB gap
            _NavItem(
              destination: _destinations[2],
              index: 2,
              onTap: _goBranch,
              currentIndex: navigationShell.currentIndex,
            ),
            _NavItem(
              destination: _destinations[3],
              index: 3,
              onTap: _goBranch,
              currentIndex: navigationShell.currentIndex,
            ),
          ],
        ),
      ),
    );
  }
}

class _Destination {
  const _Destination(this.icon, this.selectedIcon, this.label);

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.destination,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  final _Destination destination;
  final int index;
  final int currentIndex;
  final void Function(int index) onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bool selected = index == currentIndex;
    final Color tint = selected ? colors.primary : colors.textTertiary;
    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        child: SizedBox(
          height: 56,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                selected ? destination.selectedIcon : destination.icon,
                size: 24,
                color: tint,
              ),
              const SizedBox(height: 2),
              Text(
                destination.label,
                style: AppTypography.micro.copyWith(color: tint),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

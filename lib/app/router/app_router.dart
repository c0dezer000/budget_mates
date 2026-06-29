import 'package:budget_mates/app/shell/app_shell.dart';
import 'package:budget_mates/app/shell/screens/debt_screen.dart';
import 'package:budget_mates/app/shell/screens/home_screen.dart';
import 'package:budget_mates/app/shell/screens/money_screen.dart';
import 'package:budget_mates/app/shell/screens/savings_screen.dart';
import 'package:budget_mates/app/shell/screens/settings_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// App navigation (guard 06). A [StatefulShellRoute] keeps each tab's state in
/// an indexed stack; Settings is a pushed top-level route over the shell.
///
/// Exposed as a provider (not a global) so the router is per-scope and
/// testable, with no leaked navigation state (guard 05). Single router owner
/// (guard 18).
final Provider<GoRouter> routerProvider = Provider<GoRouter>((ref) {
  final router = _buildRouter();
  ref.onDispose(router.dispose);
  return router;
});

GoRouter _buildRouter() {
  return GoRouter(
    initialLocation: '/home',
    routes: <RouteBase>[
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/money',
                builder: (context, state) => const MoneyScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/debt',
                builder: (context, state) => const DebtScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/savings',
                builder: (context, state) => const SavingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}

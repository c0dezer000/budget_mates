import 'package:budget_mates/app/shell/shell_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Home / dashboard shell (real dashboard content lands in Phase 10).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ShellPlaceholder(
      title: 'Home',
      icon: Icons.home_outlined,
      message: 'Your household at a glance.\nFinances are better shared.',
      actions: <Widget>[
        IconButton(
          tooltip: 'Settings',
          icon: const Icon(Icons.settings_outlined),
          onPressed: () => context.push('/settings'),
        ),
      ],
    );
  }
}

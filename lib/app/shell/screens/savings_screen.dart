import 'package:budget_mates/app/shell/shell_placeholder.dart';
import 'package:flutter/material.dart';

/// Savings shell — shared household goals (built in Phase 6).
class SavingsScreen extends StatelessWidget {
  const SavingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShellPlaceholder(
      title: 'Savings',
      icon: Icons.savings_outlined,
      message: 'Shared household savings goals will live here.',
    );
  }
}

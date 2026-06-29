import 'package:budget_mates/app/shell/shell_placeholder.dart';
import 'package:flutter/material.dart';

/// Money shell — household income & expenses (built in Phase 3).
class MoneyScreen extends StatelessWidget {
  const MoneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShellPlaceholder(
      title: 'Money',
      icon: Icons.account_balance_wallet_outlined,
      message: 'Household income and expenses will live here.',
    );
  }
}

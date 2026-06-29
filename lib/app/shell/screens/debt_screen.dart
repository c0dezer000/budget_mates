import 'package:budget_mates/app/shell/shell_placeholder.dart';
import 'package:flutter/material.dart';

/// Debt shell — installment & revolving, kept separate (built in Phase 5).
class DebtScreen extends StatelessWidget {
  const DebtScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ShellPlaceholder(
      title: 'Debt',
      icon: Icons.credit_card_outlined,
      message: 'Installment and revolving debt will live here.',
    );
  }
}

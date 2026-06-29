import 'package:budget_mates/app/theme/app_spacing.dart';
import 'package:budget_mates/app/theme/app_typography.dart';
import 'package:budget_mates/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

/// Shared scaffold for the Phase 1 shell screens (reused by ≥3 screens →
/// extracted per guard 22). These are calm placeholders; real feature content
/// arrives in later phases. No feature/business logic here (Phase 1 rule).
class ShellPlaceholder extends StatelessWidget {
  const ShellPlaceholder({
    required this.title,
    required this.message,
    this.icon,
    this.actions,
    super.key,
  });

  final String title;
  final String message;
  final IconData? icon;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  icon ?? Icons.spa_outlined,
                  size: 40,
                  color: colors.textTertiary,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: AppTypography.body.copyWith(
                    color: colors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

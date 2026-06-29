import 'package:budget_mates/app/theme/app_colors.dart';
import 'package:budget_mates/app/theme/app_spacing.dart';
import 'package:budget_mates/app/theme/app_theme.dart';
import 'package:budget_mates/app/theme/app_typography.dart';
import 'package:budget_mates/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

/// Root application widget. Wires the light + dark themes (system-driven for
/// now; a theme-mode provider lands with navigation in the next Phase 1 slice).
///
/// Navigation/router and the real app shell are added next; this temporary home
/// renders the token layer so the design system is verifiable end-to-end.
class BudgetMatesApp extends StatelessWidget {
  const BudgetMatesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Budget Mates',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const _FoundationHome(),
    );
  }
}

/// Temporary placeholder proving the token layer renders (light + dark).
/// Replaced by the app shell + bottom navigation in the next Phase 1 slice.
class _FoundationHome extends StatelessWidget {
  const _FoundationHome();

  @override
  Widget build(BuildContext context) {
    final AppColors colors = context.colors;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text('Budget Mates', style: AppTypography.display),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Finances are better shared',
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

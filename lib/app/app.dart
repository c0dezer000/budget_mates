import 'package:budget_mates/app/router/app_router.dart';
import 'package:budget_mates/app/theme/app_theme.dart';
import 'package:budget_mates/app/theme/theme_mode_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Root application widget. Wires the light + dark themes (driven by the
/// Riverpod theme-mode provider) and the go_router navigation.
class BudgetMatesApp extends ConsumerWidget {
  const BudgetMatesApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: 'Budget Mates',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}

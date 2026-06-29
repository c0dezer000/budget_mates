import 'package:budget_mates/app/theme/app_spacing.dart';
import 'package:budget_mates/app/theme/app_typography.dart';
import 'package:budget_mates/app/theme/theme_mode_provider.dart';
import 'package:budget_mates/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Settings shell. Phase 1 surfaces the appearance (theme-mode) control to
/// exercise the Riverpod provider end-to-end; full settings arrive across later
/// phases (notifications P7, privacy/security P9).
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: <Widget>[
            Text(
              'Appearance',
              style: AppTypography.label.copyWith(color: colors.textTertiary),
            ),
            const SizedBox(height: AppSpacing.sm),
            RadioGroup<ThemeMode>(
              groupValue: themeMode,
              onChanged: (selected) {
                if (selected != null) {
                  ref.read(themeModeProvider.notifier).setMode(selected);
                }
              },
              child: Column(
                children: <Widget>[
                  for (final mode in ThemeMode.values)
                    RadioListTile<ThemeMode>(
                      value: mode,
                      title: Text(_label(mode)),
                      activeColor: colors.primary,
                      contentPadding: EdgeInsets.zero,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _label(ThemeMode mode) => switch (mode) {
    ThemeMode.system => 'Follow system',
    ThemeMode.light => 'Light',
    ThemeMode.dark => 'Dark',
  };
}

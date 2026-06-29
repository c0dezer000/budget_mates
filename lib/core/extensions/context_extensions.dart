import 'package:budget_mates/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Token-only convenience accessors over the theme (guard 21). These expose
/// *tokens*, never arbitrary values. Spacing/radii/shadows/typography/motion are
/// theme-independent and accessed via their own const classes (e.g.
/// `AppSpacing.md`); colors are theme-aware, so they come from here.
extension AppThemeX on BuildContext {
  /// Semantic color tokens for the active theme (light or dark).
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}

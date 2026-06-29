import 'package:flutter/material.dart';

/// Semantic color tokens for the household-first finance app.
///
/// Values come from `docs/ui-ux/design-tokens.md` (the single source of truth,
/// captured from the exported HTML design reference). Widgets must read these via
/// the theme (`context.colors`), never raw hex (guards 04/21). Light and dark are
/// both first-class — dark mode is a designed requirement.
///
/// Dark values for the well-specified surfaces/text/primary come from the
/// reference's dark palette. A few dark *status surfaces* and muted tones are
/// derived (marked below) pending a dedicated dark-mode design pass; the
/// saturated status hues (accent/positive/dueSoon/error) are intentionally reused
/// across themes.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.canvas,
    required this.surface,
    required this.surfaceBorder,
    required this.divider,
    required this.primary,
    required this.primaryPressed,
    required this.primaryTint,
    required this.onPrimary,
    required this.accent,
    required this.accentSurface,
    required this.positive,
    required this.positiveSurface,
    required this.dueSoon,
    required this.dueSoonSurface,
    required this.error,
    required this.errorSurface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textMuted,
    required this.disabled,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceBorder;
  final Color divider;
  final Color primary;
  final Color primaryPressed;
  final Color primaryTint;
  final Color onPrimary;
  final Color accent;
  final Color accentSurface;
  final Color positive;
  final Color positiveSurface;
  final Color dueSoon;
  final Color dueSoonSurface;
  final Color error;
  final Color errorSurface;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textMuted;
  final Color disabled;

  /// Light theme — exact values from `docs/ui-ux/design-tokens.md`.
  static const AppColors light = AppColors(
    canvas: Color(0xFFFBF8F3),
    surface: Color(0xFFEFE9E0),
    surfaceBorder: Color(0xFFE7DFD3),
    divider: Color(0xFFEBE4DA),
    primary: Color(0xFF5E54C9),
    primaryPressed: Color(0xFF4F45B5),
    primaryTint: Color(0xFFECEAFB),
    onPrimary: Color(0xFFFFFFFF),
    accent: Color(0xFFE8825B),
    accentSurface: Color(0xFFFBEBE2),
    positive: Color(0xFF3F9C7C),
    positiveSurface: Color(0xFFE6F2EC),
    dueSoon: Color(0xFFC98A2E),
    dueSoonSurface: Color(0xFFFDF1DC),
    error: Color(0xFFC25744),
    errorSurface: Color(0xFFFBEBE2),
    textPrimary: Color(0xFF221E26),
    textSecondary: Color(0xFF43404A),
    textTertiary: Color(0xFF6B6470),
    textMuted: Color(0xFF9A9298),
    disabled: Color(0xFFB7B0B8),
  );

  /// Dark theme — surfaces/text/primary from the reference dark palette;
  /// `// derived` entries to be confirmed in the dark-mode design pass.
  static const AppColors dark = AppColors(
    canvas: Color(0xFF17141B),
    surface: Color(0xFF221E2A),
    surfaceBorder: Color(0xFF332E3C),
    divider: Color(0xFF2A2630),
    primary: Color(0xFFA99CF5),
    primaryPressed: Color(0xFF8E7FE8), // derived
    primaryTint: Color(0xFF2E2A3C), // derived (dark selected surface)
    onPrimary: Color(0xFF17141B),
    accent: Color(0xFFE8825B),
    accentSurface: Color(0xFF3A2A23), // derived
    positive: Color(0xFF3F9C7C),
    positiveSurface: Color(0xFF1E2E29), // derived
    dueSoon: Color(0xFFC98A2E),
    dueSoonSurface: Color(0xFF332B1C), // derived
    error: Color(0xFFC25744),
    errorSurface: Color(0xFF332220), // derived
    textPrimary: Color(0xFFF2EFF5),
    textSecondary: Color(0xFFB6AFC0),
    textTertiary: Color(0xFF8E8796), // derived
    textMuted: Color(0xFF6B6470),
    disabled: Color(0xFF5A5563), // derived
  );

  @override
  AppColors copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceBorder,
    Color? divider,
    Color? primary,
    Color? primaryPressed,
    Color? primaryTint,
    Color? onPrimary,
    Color? accent,
    Color? accentSurface,
    Color? positive,
    Color? positiveSurface,
    Color? dueSoon,
    Color? dueSoonSurface,
    Color? error,
    Color? errorSurface,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textMuted,
    Color? disabled,
  }) {
    return AppColors(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceBorder: surfaceBorder ?? this.surfaceBorder,
      divider: divider ?? this.divider,
      primary: primary ?? this.primary,
      primaryPressed: primaryPressed ?? this.primaryPressed,
      primaryTint: primaryTint ?? this.primaryTint,
      onPrimary: onPrimary ?? this.onPrimary,
      accent: accent ?? this.accent,
      accentSurface: accentSurface ?? this.accentSurface,
      positive: positive ?? this.positive,
      positiveSurface: positiveSurface ?? this.positiveSurface,
      dueSoon: dueSoon ?? this.dueSoon,
      dueSoonSurface: dueSoonSurface ?? this.dueSoonSurface,
      error: error ?? this.error,
      errorSurface: errorSurface ?? this.errorSurface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textMuted: textMuted ?? this.textMuted,
      disabled: disabled ?? this.disabled,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }
    return AppColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceBorder: Color.lerp(surfaceBorder, other.surfaceBorder, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryPressed: Color.lerp(primaryPressed, other.primaryPressed, t)!,
      primaryTint: Color.lerp(primaryTint, other.primaryTint, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSurface: Color.lerp(accentSurface, other.accentSurface, t)!,
      positive: Color.lerp(positive, other.positive, t)!,
      positiveSurface: Color.lerp(positiveSurface, other.positiveSurface, t)!,
      dueSoon: Color.lerp(dueSoon, other.dueSoon, t)!,
      dueSoonSurface: Color.lerp(dueSoonSurface, other.dueSoonSurface, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorSurface: Color.lerp(errorSurface, other.errorSurface, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
    );
  }
}

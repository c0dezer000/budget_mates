import 'package:budget_mates/app/theme/app_colors.dart';
import 'package:budget_mates/app/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Builds the light and dark [ThemeData] from the token layer (guards 04/21).
///
/// The `AppColors` extension is attached so widgets read semantic tokens via
/// `context.colors`; the Material `ColorScheme` is derived from the same tokens
/// so framework widgets stay on-palette. Figtree is applied as the text theme.
abstract final class AppTheme {
  const AppTheme._();

  static ThemeData get light => _build(AppColors.light, Brightness.light);
  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    final ColorScheme scheme =
        ColorScheme.fromSeed(
          seedColor: c.primary,
          brightness: brightness,
        ).copyWith(
          primary: c.primary,
          onPrimary: c.onPrimary,
          surface: c.surface,
          onSurface: c.textPrimary,
          error: c.error,
        );

    final TextTheme baseText = GoogleFonts.figtreeTextTheme(
      ThemeData(brightness: brightness).textTheme,
    ).apply(bodyColor: c.textPrimary, displayColor: c.textPrimary);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.canvas,
      canvasColor: c.canvas,
      dividerColor: c.divider,
      textTheme: baseText,
      extensions: <ThemeExtension<dynamic>>[c],
      // Default text styling for headings/labels reads from AppTypography where
      // components opt in; the base text theme above covers framework widgets.
      appBarTheme: AppBarTheme(
        backgroundColor: c.canvas,
        foregroundColor: c.textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.body.copyWith(
          color: c.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

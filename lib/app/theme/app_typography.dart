import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography tokens — Figtree type ramp (`docs/ui-ux/design-tokens.md`).
///
/// Sizes/weights are theme-independent; color is applied by the theme's text
/// theme (so these styles carry no color). Money/KPIs use tabular figures.
/// Single owner of the type scale (guards 04/21).
abstract final class AppTypography {
  const AppTypography._();

  /// Tabular figures — apply to every money/KPI number for stable alignment.
  static const List<FontFeature> tabularFigures = <FontFeature>[
    FontFeature.tabularFigures(),
  ];

  static TextStyle get display => GoogleFonts.figtree(
    fontSize: 34,
    fontWeight: FontWeight.w700,
    letterSpacing: -1, // ≈ -0.03em at 34px
    height: 1.1,
  );

  static TextStyle get kpi => GoogleFonts.figtree(
    fontSize: 26,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
    fontFeatures: tabularFigures,
  );

  static TextStyle get body => GoogleFonts.figtree(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    height: 1.35,
  );

  static TextStyle get label =>
      GoogleFonts.figtree(fontSize: 13, fontWeight: FontWeight.w500);

  static TextStyle get micro => GoogleFonts.figtree(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.4,
  );

  /// Money figures at body size with tabular figures (centralized; the money
  /// formatter in `core/money` pairs with this style in later phases).
  static TextStyle get money => body.copyWith(fontFeatures: tabularFigures);
}

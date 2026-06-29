/// Spacing tokens — 4px base system (`docs/ui-ux/design-tokens.md`).
///
/// Theme-independent, so these are plain compile-time constants (the single
/// owner of spacing values). Widgets use these tokens, never magic numbers
/// (guard 21).
abstract final class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  /// Minimum interactive touch target (guard 04).
  static const double minTouchTarget = 44;
}

import 'package:flutter/animation.dart';

/// Motion tokens (`docs/ui-ux/motion-tokens.md`). Theme-independent constants —
/// the single owner of durations/curves (guard 23). Calm, fast, purposeful.
abstract final class AppMotion {
  const AppMotion._();

  /// Button press, small state changes (120–180ms).
  static const Duration fast = Duration(milliseconds: 150);

  /// Sheets, transitions, switchers (200–300ms).
  static const Duration standard = Duration(milliseconds: 250);

  /// Success / celebration, larger reveals (350–500ms).
  static const Duration slow = Duration(milliseconds: 400);

  /// Standard ease-in-out for most transitions.
  static const Curve easingStandard = Curves.easeInOut;

  /// Emphasized curve for entrances / celebrations.
  static const Curve easingEmphasized = Curves.easeInOutCubicEmphasized;
}

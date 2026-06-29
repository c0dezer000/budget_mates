import 'package:flutter/widgets.dart';

/// Elevation / shadow tokens (`docs/ui-ux/design-tokens.md`).
///
/// Multi-layer CSS shadows from the reference are translated to
/// `List<BoxShadow>`. Soft and low — calm, not heavy. The `primaryGlow` is the
/// violet CTA signature. Single owner of shadow values (guard 21).
abstract final class AppShadows {
  const AppShadows._();

  static const Color _ink = Color(0xFF221E26); // text-primary ink for shadows
  static const Color _violet = Color(0xFF5E54C9); // primary, for the CTA glow

  /// Resting card: `0 1px 2px /.05`, `0 10px 24px -14px /.22`.
  static final List<BoxShadow> card = <BoxShadow>[
    BoxShadow(
      color: _ink.withValues(alpha: 0.05),
      offset: const Offset(0, 1),
      blurRadius: 2,
    ),
    BoxShadow(
      color: _ink.withValues(alpha: 0.22),
      offset: const Offset(0, 10),
      blurRadius: 24,
      spreadRadius: -14,
    ),
  ];

  /// Raised card: `0 8px 18px -6px /.16`, `0 24px 50px -18px /.28`.
  static final List<BoxShadow> cardRaised = <BoxShadow>[
    BoxShadow(
      color: _ink.withValues(alpha: 0.16),
      offset: const Offset(0, 8),
      blurRadius: 18,
      spreadRadius: -6,
    ),
    BoxShadow(
      color: _ink.withValues(alpha: 0.28),
      offset: const Offset(0, 24),
      blurRadius: 50,
      spreadRadius: -18,
    ),
  ];

  /// Primary CTA violet glow: `0 10px 18px -8px /.7`.
  static final List<BoxShadow> primaryGlow = <BoxShadow>[
    BoxShadow(
      color: _violet.withValues(alpha: 0.7),
      offset: const Offset(0, 10),
      blurRadius: 18,
      spreadRadius: -8,
    ),
  ];

  /// Focus ring: `0 0 0 3px /.12`.
  static final List<BoxShadow> focusRing = <BoxShadow>[
    BoxShadow(
      color: _violet.withValues(alpha: 0.12),
      blurRadius: 0,
      spreadRadius: 3,
    ),
  ];

  /// Sheet / overlay: `0 30px 55px -34px /.5`.
  static final List<BoxShadow> sheet = <BoxShadow>[
    BoxShadow(
      color: _ink.withValues(alpha: 0.5),
      offset: const Offset(0, 30),
      blurRadius: 55,
      spreadRadius: -34,
    ),
  ];
}

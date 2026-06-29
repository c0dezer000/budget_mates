import 'package:flutter/widgets.dart';

/// Radius tokens (`docs/ui-ux/design-tokens.md`). Theme-independent constants —
/// the single owner of corner-radius values (guard 21).
abstract final class AppRadii {
  const AppRadii._();

  static const double xs = 10; // inner chips, small controls
  static const double sm = 12; // small cards / tiles
  static const double md = 14; // buttons, inputs, fields
  static const double lg = 16; // cards
  static const double xl = 20; // large / list cards
  static const double sheet = 28; // bottom-sheet top corners (22–32)
  static const double badge = 99; // status / type badges, toggles
  static const double pill = 999; // chips, pills, segmented, FAB

  static const BorderRadius button = BorderRadius.all(Radius.circular(md));
  static const BorderRadius input = BorderRadius.all(Radius.circular(md));
  static const BorderRadius card = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius listCard = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius pillShape = BorderRadius.all(Radius.circular(pill));
  static const BorderRadius sheetTop = BorderRadius.vertical(
    top: Radius.circular(sheet),
  );
}

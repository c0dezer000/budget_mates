import 'package:flutter/widgets.dart';

/// Reduced-motion helpers (guard 23). Essential state feedback must still be
/// shown when reduced motion is on — these only collapse *movement*, replacing
/// it with instant/opacity changes.

/// Whether the OS has requested reduced motion.
bool reducedMotionOf(BuildContext context) =>
    MediaQuery.maybeOf(context)?.disableAnimations ?? false;

/// The effective duration for a movement animation: [Duration.zero] under
/// reduced motion (so the change is instant), otherwise [full].
Duration motionDuration(BuildContext context, Duration full) =>
    reducedMotionOf(context) ? Duration.zero : full;

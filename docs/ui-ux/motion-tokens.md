# Motion Tokens — `AppMotion` Plan (Phase 0)

> Implements guard 23. Defines the motion token set + reduced-motion strategy +
> per-component rules. Motion mapped from the HTML reference is captured in
> `docs/ui-ux/design-reference-capture.md` (Motion section). **No animation is
> built in Phase 0**; this is what Phase 1 will implement as `AppMotion` and a
> `ReducedMotionWrapper`. Calm, purposeful, fast, performance-safe, accessible.

## `AppMotion` tokens

| Token | Value | Use |
|---|---|---|
| `durationFast` | 120–180ms | button press, small state changes |
| `durationStandard` | 200–300ms | sheets, transitions, switchers |
| `durationSlow` | 350–500ms | success/celebration, larger reveals |
| `easingStandard` | standard ease-in-out | most transitions |
| `easingEmphasized` | emphasized curve | entrances / celebrations |
| `reducedMotion` | opacity-only fade fallback | no movement/bounce/parallax |
| `maxRepeats` | decorative loops **disallowed** | scanner line is the only bounded exception |

## Reduced motion (mandatory)

When OS reduced-motion is on (`MediaQuery.disableAnimations` /
`accessibleNavigation`), a `ReducedMotionWrapper` helper:

- disables non-essential movement; replaces movement with opacity fades;
- removes bounce/parallax/decorative repetition;
- **keeps essential feedback:** loading, success, error, sync status, progress,
  completion are still communicated (as fades / static states).

## Performance rules

- Target 60fps; prefer opacity/transform/controlled-size over layout-heavy motion.
- Never block input; **never delay form submission or navigation**.
- Avoid animating large lists; test on emulator **and** real device.
- Flutter-native first (`AnimatedOpacity`, `AnimatedSwitcher`, `AnimatedContainer`,
  `AnimatedCrossFade`, `TweenAnimationBuilder`, page/sheet transitions);
  `AnimationController` only when precise control is required.
- Lottie/Rive only with **written justification** (guards 05/19/23) — never where
  native suffices.

## Per-component rules (baseline)

| Component | Motion | Token | Reduced-motion fallback |
|---|---|---|---|
| Buttons | `AppPressedScale` | fast | no scale (instant) |
| Bottom sheets | `AppBottomSheetTransition` | standard | fade in/out |
| Status/state change | `AppAnimatedSwitcher`/`AppStatusTransition` | fade | instant swap |
| List insertion | subtle slide+fade | standard | fade only |
| Success | `AppSuccessPulse` (opt. Lottie) | slow | calm fade |
| Debt/savings progress | progress fill (`growBar` inspiration) | standard | static/instant fill |
| Receipt scan | `ReceiptScannerLine` (bounded) + `ChecklistStepAnimation` | standard | static progress |

## Reference-mapped motion (do not over-port)

- `sparkle` → **success feedback** → `AppSuccessPulse` (savings "You did it,",
  "Expense saved"). Subtle/slow; reduced-motion = fade. Do **not** port a 1–2s
  looping sparkle.
- `growBar` → **progress fill** (debt/savings bars). Standard; reduced-motion =
  instant/static.
- `floatY` → **decorative, doc-only**. Do **not** port to the app.

## Testing expectations (Phase 1+)

- Widget test: reduced-motion fallback still shows essential feedback.
- Test: critical animations do not block save/navigation.
- Animation performance (60fps) checks on critical flows (emulator + real device).

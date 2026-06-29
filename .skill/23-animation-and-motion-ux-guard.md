# .skill/23-animation-and-motion-ux-guard.md

## Purpose

Ensure motion is purposeful, calm, performant, accessible, and consistent with the
finance identity. Flutter-native first; external packages only when justified;
reduced-motion always respected.

## When to use

Any work involving: UI screens, navigation, bottom sheets, button interactions,
form feedback, loading/empty/success/error states, receipt scanning, savings goal
completion, dashboard cards, notifications, onboarding, UX polish, or
accessibility/reduced-motion behavior.

> Motion mapped from the HTML reference is captured in
> `docs/ui-ux/design-reference-capture.md` (Motion section): `sparkle` →
> `AppSuccessPulse` (success), `growBar` → progress fill, `floatY` →
> decorative/doc-only (**do not port**). The reference's looping demo animations
> are not app behavior — apply the calm/reduced-motion rules below.

## Motion tokens (define in Phase 0/1, use everywhere)

```txt
durationFast      : 120ms–180ms   (button press, small state changes)
durationStandard  : 200ms–300ms   (sheets, transitions, switchers)
durationSlow       : 350ms–500ms   (success/celebration, larger reveals)
easingStandard    : standard ease-in-out curve
easingEmphasized  : emphasized curve for entrances/celebrations
reducedMotion     : fade/opacity-only fallback; no movement/bounce/parallax
maxRepeats        : decorative/looping animation effectively disallowed
                    (scanner line is the bounded, justified exception)
perComponentRules : documented usage rule per component (below)
```

## Rules to enforce

### Purposeful & calm
- Animations must be fast, subtle, smooth, purposeful, performance-safe, and
  consistent with calm finance.
- **Must not** be: excessive, distracting, childish, too slow, stressful, overly
  bouncy, aggressive shakes, panic-like flashing, input-blocking, or heavy on
  low-end devices.

### Flutter-native first
Prefer: `AnimatedContainer`, `AnimatedOpacity`, `AnimatedSwitcher`,
`AnimatedCrossFade`, `TweenAnimationBuilder`, `Hero` (where appropriate), page
transitions, bottom-sheet transitions. Use `AnimationController` only when precise
control is required.

### External packages only when justified
- **Lottie:** allowed for lightweight illustration-style success/empty states.
- **Rive:** allowed for advanced interactive animation only.
- Do **not** add animation packages without a clear product need, and never where
  native animation suffices. Adding one requires written justification (guard
  05/19).

### Reduced motion (mandatory)
When OS reduced-motion is enabled:
- Disable non-essential movement; replace movement with opacity fades.
- Remove bounce, parallax, repeated decorative animation.
- **Keep essential state feedback:** loading, success, error, sync status,
  progress, completion must still be communicated.
- Provide a `ReducedMotionWrapper`/helper that reads
  `MediaQuery.disableAnimations`/`accessibleNavigation`.

### Performance
- Target 60fps; prefer opacity/transform/controlled-size over layout-heavy
  animation.
- Avoid animating large lists unnecessarily.
- Never block user input during non-critical animation; **never delay form
  submission or navigation.**
- Test on emulator **and** real device.

### Per-component usage rules (baseline)
- Buttons → `AppPressedScale` (fast, subtle).
- Bottom sheets → `AppBottomSheetTransition` (standard).
- State changes/status → `AppAnimatedSwitcher` / `AppStatusTransition` (fade).
- List insertion → subtle slide+fade (standard), not for huge lists.
- Success → `AppSuccessPulse` / optional Lottie (slow), reduced-motion = fade.
- Receipt scan → `ReceiptScannerLine` (bounded), `ChecklistStepAnimation`;
  non-blocking; reduced-motion = static progress.

## Files or areas usually affected

- `app/motion/`, `shared/animations/`
- All `features/**/presentation/`

## Common mistakes to prevent

- Decorative loops; bouncy/childish motion.
- Animations that delay save/navigation.
- Ignoring reduced-motion.
- Adding Lottie/Rive without need.
- Layout-thrash animations / jank on low-end devices.

## Required review checklist

- [ ] Motion is purposeful + calm; within token durations/curves.
- [ ] Flutter-native used unless package justified (documented).
- [ ] Reduced-motion fallback present; essential feedback preserved.
- [ ] No input blocking; no delay to save/navigation.
- [ ] Performance-safe (opacity/transform; no big-list thrash).
- [ ] Per-component rule followed.

## Required output format

Router implementation/review format; include "Motion tokens used" and the
reduced-motion fallback for each animation added.

## Testing expectations

- Widget tests for reduced-motion fallback (essential feedback still shown).
- Tests that critical animations do not block save/navigation.
- Animation performance checks (60fps) on critical flows, emulator + real device.

## Phase-gate impact

A phase fails if motion is excessive/blocking, reduced-motion is unsupported, an
unjustified animation package was added, or performance checks fail.

# .skill/06-navigation-and-screen-flow-guard.md

## Purpose

Keep navigation predictable, mobile-first, and consistent with the app shell,
bottom navigation, and center Add action. Ensure flows match approved screen maps
and the household-first experience.

## When to use

- Any new screen, route, tab, bottom sheet, or navigation change.
- Defining or editing the app shell, bottom nav, or Add menu.
- Deep links and back-stack behavior.

## Rules to enforce

1. **Single routing solution:** `go_router`. No mix of `Navigator.push` ad hoc
   and declarative routing for primary navigation.
2. **App shell** hosts persistent bottom navigation with a **center Add action**.
   Primary tabs (per approved map): Home, Money, Add (center), Debt, Savings —
   with Settings reachable from Home/profile. Confirm final tab set in Phase 1.
3. **Add flows use bottom sheets**, not full pages, unless the flow is multi-step
   and complex (then a dedicated route is acceptable and must be documented).
4. One clear primary action per screen.
5. Back behavior is predictable; modal/bottom-sheet dismissal never loses
   unsaved user input without a confirm.
6. Route names/paths centralized (no magic strings scattered in widgets).
7. Page/sheet transitions use motion tokens (see guard 23); reduced-motion safe.
8. Deep links resolve to a valid, authorized destination (guard 03/14).
9. No dead-end screens; every screen has a clear next/primary action or exit.

## Files or areas usually affected

- `app/router/`
- `shared/widgets/` (AppShell, BottomNav, CenterAddButton, AppBottomSheet)
- `features/**/presentation/` screens
- `docs/ui-ux/` screen maps

## Common mistakes to prevent

- Mixing imperative and declarative navigation.
- Add flows as full pages when a bottom sheet is the pattern.
- Magic-string routes.
- Losing form input on accidental sheet dismissal.
- Transitions that ignore reduced-motion.
- Building routes for unapproved/future-phase screens.

## Required review checklist

- [ ] Uses `go_router` and centralized route definitions.
- [ ] App shell + bottom nav + center Add consistent.
- [ ] Add flows use bottom sheets (or documented exception).
- [ ] One primary action per screen; no dead ends.
- [ ] Transitions use motion tokens; reduced-motion safe.
- [ ] Unsaved-input protection on dismissal.
- [ ] Deep links resolve to authorized destinations.

## Required output format

Router implementation/review format + file ownership check for new
screens/routes.

## Testing expectations

- Widget/integration tests for tab switching and Add menu.
- Tests that bottom sheets open/close and protect unsaved input.
- Navigation tests for critical flows in Phase 11.

## Phase-gate impact

A phase fails if navigation is inconsistent, uses magic strings, breaks the
shell/Add pattern, or routes to unapproved screens.

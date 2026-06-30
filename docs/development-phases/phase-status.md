# Phase Status — Live Tracker

> **Single source of truth for the current phase.** The router header
> (`.skill/00-household-finance-skill-router.md`) reads `Current phase:` and
> `Phase status & completed work:` from this file. The **binding scope** for each
> phase lives in
> `docs/development-phases/household-finance-phase-by-phase-development-plan.md`;
> this file only tracks **live state**.
>
> **Owned by `.skill/20-phase-by-phase-development-guard.md`.** Update this file
> only on a phase transition or when a gate-item's status changes. Every project
> response's phase header must match this file.

## Phase-state vocabulary
`Not started` · `In progress` · `In review` · `Complete (pending approval)` ·
`Approved`

---

## Active phase

**Phase 1 — App Shell, Navigation, Design System, and Base Motion (In progress)**

**Approved through:** Phase 0 — approved by the user on 2026-06-29.

---

## Phase 1 — work log

- _In progress._ Building the token-backed theme layer first (the design/motion
  token docs become real `ThemeExtension`s), then the app shell + navigation +
  design-system primitives + base motion (per the phase plan's Phase 1 scope).

## Completed so far (Phase 0) — APPROVED
- `.skill` system installed — skill router + 23 guard files (24 files total).
- Phase-by-phase development plan created.
- Exported HTML design reference captured →
  `docs/ui-ux/design-reference-capture.md` (exact tokens, type scale, radii,
  elevation, component specs, per-screen breakdown).
- Router header upgraded to include phase-awareness fields (this tracker added).
- **Design-token plan** authored → `docs/ui-ux/design-tokens.md` (semantic
  `ThemeExtension` mapping of the captured values; light + dark).
- **Motion-token plan** authored → `docs/ui-ux/motion-tokens.md` (`AppMotion`
  tokens, reduced-motion strategy, per-component rules).
- **Lint/format config** authored → `analysis_options.yaml` (flutter_lints +
  strict modes + `avoid_print` error + riverpod_lint via custom_lint).
- **Justified, pinned `pubspec.yaml`** authored (exact pins + per-dependency
  justification; feature/animation packages deferred to their phases).
- **Architecture decisions** recorded → `docs/architecture/architecture-decisions.md`
  (ADR-001…011) and `docs/architecture/folder-structure.md` (feature-first map).
- **Environment/flavor strategy** authored →
  `docs/architecture/environment-and-flavor-strategy.md` (dev/staging/prod).
- **Testing baseline + coverage targets** authored →
  `docs/qa/testing-baseline.md` (test types, CI gate, coverage thresholds).
- **Folder skeleton** scaffolded (`lib/{app,core,shared,features,services}`,
  `test/{unit,widget,integration}`, `docs/api-contracts`) — structure only, no
  Dart logic.
- **Flutter project generated** with the installed SDK (Flutter stable 3.44.4 /
  Dart 3.12.2): `flutter create --org com.saako --project-name budget_mates
  --platforms android,ios`. Android + iOS projects created; our authored
  `pubspec.yaml` + `analysis_options.yaml` restored over the template.
- **Pins verified + reconciled** against the SDK (`flutter pub get` green). Exact
  resolved versions pinned (e.g. flutter_riverpod 3.1.0, go_router 17.3.0, drift
  2.31.0, freezed 3.2.3, riverpod_lint 3.1.0). `pubspec.lock` committed.
- **Green baseline confirmed:** `flutter analyze` (0 issues), `dart format
  --set-exit-if-changed` (clean), `flutter test` (template smoke test passes),
  `dart run custom_lint` (0 issues). This is the Phase 0 baseline harness.

## Phase 0 gate — CLOSED
- Definition of Ready / Definition of Done — confirmed as final (phase plan).
- `git init` done; Phase 0 baseline committed on `main`
  (`chore: Phase 0 foundation …`). Phase 1 work on branch `phase-1-app-shell`.
- **Phase 0 reviewed and approved by the user on 2026-06-29.**

> Toolchain note (not a gate item): `flutter doctor` shows Android SDK + Visual
> Studio (Windows desktop) missing. Web preview (Chrome) works now. To run on an
> Android device/emulator, install Android Studio + Android SDK. iOS builds
> require macOS (defer to a Mac/CI). The generated `lib/main.dart` is the Flutter
> demo counter — a temporary placeholder to be replaced by the app shell in
> Phase 1.

---

## Active-phase gate checklist (Phase 1)

> Mirrors the Phase Completion Checklist in the plan. Phase 1 = app shell,
> navigation, design system, base motion (no feature business logic).

```txt
[ ] App shell + bottom nav + center Add action + SafeArea
[ ] Global theme provider; light + dark ThemeExtensions applied (no literals)
[ ] Token-backed utility layer (AppColors/Spacing/Radii/Shadows/Typography/Motion)
[ ] Base components: AppButton, AppCard, AppInput, AppBadge, StatusBadge
[ ] States: EmptyState, LoadingState, ErrorState, SyncStatusBanner
[ ] AppBottomSheet wrapper; base screen scaffolds (Home/Money/Add/Debt/Savings/Settings)
[ ] Base motion: press scale, sheet transition, status switcher; ReducedMotionWrapper
[ ] Reduced-motion fallbacks verified
[ ] Widget tests: shell, nav, each design-system component + states, reduced-motion
[ ] Manual QA: navigate shells, open Add sheet, toggle reduced motion, small phone + tablet
[ ] No known P0/P1 defects
[ ] Documentation updated (component catalog / screen map)
[ ] Code reviewed
[ ] No duplicate functionality introduced
[ ] Reusable component strategy followed (rule of three; shared/ promotion)
[ ] Design system consistency confirmed (tokens only; visual matches HTML direction)
[ ] Animation consistency confirmed (token durations/curves; no decorative loops)
[ ] Product rules confirmed (no feature logic; calm copy)
[ ] No partner-attribution violation
[ ] Phase marked complete
```

---

## Phase ledger
| Phase | State | Approved |
|------|-------|----------|
| 0 — Product Finalization & Technical Foundation | Approved | 2026-06-29 |
| 1 — App Shell, Navigation, Design System, Base Motion | In progress | — |
| 2 — Household & Onboarding | Not started | — |
| 3 — Money: Income & Expenses | Not started | — |
| 4 — Receipt Scanning & Auto Expense | Not started | — |
| 5 — Debt: Installment & Revolving | Not started | — |
| 6 — Savings Goals | Not started | — |
| 7 — Notifications & Reminders | Not started | — |
| 8 — Offline Sync & Reliability | Not started | — |
| 9 — Security, Privacy & Audit | Not started | — |
| 10 — Reports, Dashboard, Analytics | Not started | — |
| 11 — QA, SQA & UAT | Not started | — |
| 12 — Production Readiness & Release | Not started | — |
| 13 — Theme Selection & Personalization (post-1.0) | Not started | — |

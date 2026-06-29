# Testing Baseline & Coverage Targets (Phase 0)

> Implements guard 16. Defines the test harness, directory layout, CI gate, and
> coverage targets used from Phase 1 onward. No app tests exist yet (no feature
> code in Phase 0); this is the baseline they must meet.

## Test types (guard 16)

- **Unit** — calculation/money/debt-progress/savings-progress/duplicate-detection/
  validators/notification-grouping. The calculation layer is effectively mandatory
  coverage.
- **Widget** — forms, design-system primitives, reusable components, reduced-motion
  fallback behavior.
- **Integration** — critical flows as they land: onboarding, add income/expense,
  receipt scan→review→save, debt-linked expense + reversal, contribution, sync/
  offline.
- **Accessibility** — contrast, semantic labels, 44px touch targets (formalized
  Phase 11).
- **Animation performance** — 60fps, no jank on critical flows (emulator + real
  device).
- **Offline/sync matrix** (guard 12) and **no-attribution/privacy checks**
  (guard 02/14) from the phase they first apply.

## Directory layout

```txt
test/
  unit/
  widget/
  integration/   # integration_test/ for on-device flows
```

## Tooling

- `flutter_test` + `integration_test` (SDK) + `mocktail` for doubles.
- Coverage via `flutter test --coverage` → `coverage/lcov.info`.

## Coverage targets

| Layer | Target | Rationale |
|---|---|---|
| Domain / calculation / money | **≥ 90% line** (aim 100% on `CalculationService`, `Money`, validators, duplicate keys) | wrong money = product failure (Risk R2) |
| Repositories / services (logic) | ≥ 80% | data integrity, sync correctness |
| Shared widgets / design-system | key render + variants + states + reduced-motion | guard 04/23 |
| Feature presentation | critical paths + every form's validation | guard 16 |
| App-wide line coverage (informational) | ≥ 70% | overall floor, not a substitute for the above |

## Discipline (non-negotiable)

- New derived value → new unit test. No exceptions (guard 16).
- Every fixed bug gets a regression test before the fix is closed.
- No calculation merges without unit tests.
- Reduced-motion + accessibility verified for any UI slice that ships.

## CI gate (per phase)

```txt
flutter analyze            # zero issues (analysis_options.yaml; avoid_print = error)
dart format --set-exit-if-changed .
flutter test --coverage    # required tests green; coverage targets met
dart run custom_lint       # riverpod_lint clean
```

A phase cannot pass its gate with failing required tests, P0/P1 defects, or an
incomplete manual QA + SQA checklist (guard 16/20).

## Manual QA / SQA / UAT

- Each phase maintains a manual QA checklist and SQA checklist under `docs/qa/`.
- UAT scenarios authored for user-facing flows; consolidated UAT signoff in
  Phase 11.
- Standing SQA checks every phase: **no banned partner-attribution language**,
  minor-units money, calc-layer usage, calm copy.

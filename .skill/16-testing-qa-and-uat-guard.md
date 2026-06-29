# .skill/16-testing-qa-and-uat-guard.md

## Purpose

Ensure correctness, reliability, accessibility, and motion quality through a
consistent testing and QA strategy across all phases.

## When to use

- Any feature, calculation, component, or flow.
- Defining test scope for a phase or PR.
- QA/SQA/UAT planning and sign-off.

## Rules to enforce

### Required test types
- **Unit tests:** calculation logic, money formatting, debt progress, savings
  progress, receipt duplicate detection, validators, notification grouping.
- **Widget tests:** forms, design-system components, reusable components,
  reduced-motion behavior where applicable.
- **Integration tests:** critical flows (onboarding, add expense/income, receipt
  scan→save, debt-linked expense + reversal, contribution, sync/offline).
- **Accessibility checks:** contrast, semantic labels, touch targets.
- **Animation performance checks:** target 60fps; no jank on critical flows;
  verify on emulator + real device.
- **Offline/sync test matrix** (guard 12).
- **No-attribution/privacy checks** (guard 02/14).
- **Regression tests for dashboard KPIs** (guard 11).

### Discipline
- Tests live under `test/unit`, `test/widget`, `test/integration`.
- New derived value → new unit test (no exceptions).
- Bugs get a regression test before fix is closed.
- Coverage targets defined in Phase 0 (e.g. domain/calculation ≥ high
  threshold); calculation layer effectively mandatory coverage.
- Manual QA checklist + SQA checklist per phase; UAT scenarios for user-facing
  flows.

### Definition of done (testing slice)
- Required unit/widget/integration tests pass.
- No P0/P1 defects.
- Accessibility + reduced-motion verified for the slice.

## Files or areas usually affected

- `test/unit/`, `test/widget/`, `test/integration/`
- `docs/qa/` (checklists, UAT scenarios, test matrices)

## Common mistakes to prevent

- Shipping calculations without unit tests.
- No reduced-motion or accessibility verification.
- Skipping regression tests for fixed bugs.
- Untested offline/sync paths.
- Treating manual QA as optional.

## Required review checklist

- [ ] Correct test types present for the change.
- [ ] Calculations covered by unit tests.
- [ ] Reduced-motion + accessibility verified where relevant.
- [ ] Offline/sync covered where relevant.
- [ ] No-attribution check passes.
- [ ] Manual QA + SQA checklist updated; UAT scenarios for user flows.

## Required output format

Router review/implementation format; include a "Test plan" listing the specific
unit/widget/integration tests added or required.

## Testing expectations

This guard defines them. Every other guard's "Testing expectations" funnel here.

## Phase-gate impact

A phase cannot pass without its required tests passing, no P0/P1 defects, and
completed manual QA + SQA checklists.

# .skill/20-phase-by-phase-development-guard.md

## Purpose

Enforce strict phase-by-phase delivery: each phase must be completed, tested,
reviewed, documented, and approved before the next begins. This guard owns the
phase-gate rule.

## When to use

- Planning a phase, transitioning between phases, or scoping any task (to confirm
  it belongs to the current phase).

## Rules to enforce

1. **Source of phases:**
   `docs/development-phases/household-finance-phase-by-phase-development-plan.md`
   is binding. Work outside the current approved phase is deferred or escalated.
2. **Each phase must define:** goal, scope, features included/excluded, required
   screens, widgets/components, data models, services/providers, validations,
   tests, animation/motion behavior (if any), manual QA checklist, SQA checklist,
   acceptance criteria, definition of done, exit criteria, risks, developer notes.
3. **Phase-gate rule — do not advance unless ALL are true:**
   - Feature scope completed
   - Required screens completed
   - Required widgets/components completed
   - Required validations completed
   - Required animations implemented where applicable
   - Required reduced-motion behavior implemented where applicable
   - Required unit tests passing
   - Required widget tests passing
   - Required integration tests passing where applicable
   - Manual QA checklist completed
   - No known P0/P1 defects
   - Documentation updated
   - Code reviewed
   - No duplicate functionality introduced
   - Reusable component strategy followed
   - Design system consistency confirmed
   - Animation consistency confirmed
   - Product rules confirmed
   - No partner-attribution violation
   - Phase marked complete
4. **No feature development before Phase 0 approval.**
5. **Live phase status is tracked in `docs/development-phases/phase-status.md`**
   — this guard **owns** that file. Update it only on a phase transition or when
   a gate-item's status changes. The binding scope stays in the phase plan; the
   tracker holds live state.
6. **Phase-state vocabulary:** `Not started` / `In progress` / `In review` /
   `Complete (pending approval)` / `Approved`.
7. **Header ↔ tracker consistency:** every response's `Current phase:` and
   `Phase status & completed work:` (router header) must match
   `phase-status.md`. A mismatch is a process defect — fix the tracker or the
   header before proceeding.

## Files or areas usually affected

- `docs/development-phases/household-finance-phase-by-phase-development-plan.md`
- `docs/development-phases/phase-status.md` (the live tracker — owned here)
- `docs/qa/` checklists

## Common mistakes to prevent

- Starting a phase before the previous one passed its gate.
- Building future-phase features "while we're here".
- Marking a phase done without tests/QA/docs.
- Skipping reduced-motion or attribution checks.

## Required review checklist

- [ ] Task is within the current approved phase.
- [ ] Phase definition complete (all required sections).
- [ ] Every phase-gate item satisfied before advancing.
- [ ] Phase status + docs updated.
- [ ] `phase-status.md` tracker updated to reflect new state.
- [ ] Response header phase fields match the tracker.

## Required output format

Router review/implementation format; for transitions, output a completed
**Phase Completion Checklist** with pass/fail per item.

## Testing expectations

- Confirms required tests for the phase exist and pass (delegates specifics to
  guard 16).

## Phase-gate impact

This guard *is* the phase gate. Any unmet item blocks advancement.

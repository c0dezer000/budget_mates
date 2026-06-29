# .skill/17-code-review-refactor-cleanup-guard.md

## Purpose

Keep the codebase clean, consistent, and free of duplication through disciplined
review and safe refactoring — without premature abstraction.

## When to use

- Reviewing any change; performing any refactor or cleanup; before a phase gate.

## Rules to enforce

1. **No duplicate functionality** — duplicate widgets, components, animation
   helpers, services, repositories, providers, validators, routes, models, or
   calculation logic are not allowed (coordinate with guards 18, 22, 11).
2. **Refactor before duplicate:** if similar logic exists, extend/refactor rather
   than copy.
3. **Reuse rule of three:** extract a reusable component on the 3rd occurrence
   (or immediately if it's a design-system/money/status/privacy/animation
   component) — not earlier (guard 22).
4. **No premature abstraction:** don't generalize for one use case.
5. **Layering respected** (guard 05): no business logic in widgets, no data
   access in presentation.
6. **Tokens, not literals** (guards 04/21).
7. Refactors must be **behavior-preserving** and covered by tests before/after.
8. Dead code, unused files, and commented-out blocks removed.
9. Lints + format clean; no `print`; consistent naming.
10. Each review uses the file ownership check (guard 18) when files are
    added/moved.

## Files or areas usually affected

- Any file under review; especially `shared/` and `services/` where duplication
  tends to accumulate.

## Common mistakes to prevent

- Copy-paste components/logic.
- Premature/over-general abstractions.
- Refactors without test coverage (behavior drift).
- Leftover dead code.
- Sneaking in feature changes during a "cleanup".

## Required review checklist

- [ ] No new duplication; reuse/extend chosen where applicable.
- [ ] Abstractions justified (rule of three / design-system).
- [ ] Layering + token rules honored.
- [ ] Behavior preserved; tests green before & after.
- [ ] Dead code removed; lints/format clean.
- [ ] File ownership check done for moved/added files.

## Required output format

Router **review** format; for refactors, also list "Files to modify / not to
touch" and confirm behavior preservation.

## Testing expectations

- Existing tests pass unchanged for behavior-preserving refactors.
- New shared components gain widget tests.
- Add regression tests when cleanup reveals a latent bug.

## Phase-gate impact

A phase fails its gate if duplication exists, abstractions are unjustified, or
refactors changed behavior without test coverage.

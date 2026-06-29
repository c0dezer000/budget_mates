# .skill/01-product-source-of-truth-guard.md

## Purpose

Establish a single, ordered source of truth so that no task drifts from approved
product, design, architecture, and code. This guard prevents "the request said
so" from overriding approved decisions and the household-first identity.

## When to use

- Any time a request might conflict with existing docs, design, or code.
- Start of every phase and every non-trivial task.
- Whenever requirements are ambiguous or appear to contradict prior decisions.

## Rules to enforce

1. Resolve facts using the source-of-truth order defined in the router:
   product docs → UI/UX direction → exported HTML reference → mockups → phase plan
   → architecture → source code → reusable widgets → animation utilities → data
   models/API → tests → new request.
2. If the new request conflicts with any higher source, **stop and surface the
   conflict** with options before changing anything.
3. The exported HTML is a **visual reference only**. Translate its visual language
   (layout, color usage, spacing, hierarchy, composition) into clean Flutter
   widgets. Never port HTML structure or demo-only elements into production
   architecture unless the requirements validate them.
4. Demo/placeholder data in the HTML is never a data model.
5. Treat the phase plan as binding scope control; out-of-phase requests must be
   deferred or escalated.
6. Keep this guard's decisions traceable — record architecture/product decisions
   in `docs/architecture/` so future tasks inherit them.

## Files or areas usually affected

- `docs/` (product, ui-ux, architecture, api-contracts, qa)
- `docs/development-phases/household-finance-phase-by-phase-development-plan.md`
- Any file touched by an ambiguous or conflicting request.

## Common mistakes to prevent

- Implementing a request that silently breaks household-first rules.
- Copying HTML DOM structure 1:1 into Flutter.
- Treating mockup demo numbers as real calculation logic.
- Building future-phase features because the request asked.
- Losing decisions in chat instead of documenting them.

## Required review checklist

- [ ] Request mapped against the source-of-truth order.
- [ ] No conflict with product rules / design / architecture / code; or conflict
      surfaced explicitly.
- [ ] HTML used only as visual reference, not architecture.
- [ ] Scope is within the current approved phase.
- [ ] Any new decision recorded in `docs/architecture/`.

## Required output format

Use the router's review or implementation format. When a conflict is found,
include a clear "Conflict found / Sources involved / Recommended resolution"
block before proceeding.

## Testing expectations

No direct code tests, but verify that resulting changes do not break existing
tests that encode approved behavior. New approved decisions that affect behavior
must gain coverage in the relevant guard's test scope.

## Phase-gate impact

A phase cannot pass its gate if implemented behavior contradicts a
higher-priority source of truth or if decisions were made without documentation.

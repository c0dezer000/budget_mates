# .skill/11-data-model-and-calculation-guard.md

## Purpose

Guarantee correct, consistent, auditable data modeling and that **all derived
values come from one calculation layer** — no duplicated math anywhere.

## When to use

- Any data model, mapper, migration plan, or derived value.
- Any totals, net income, debt progress, savings progress, dashboard KPI.

## Rules to enforce

### Money & numbers
- Money stored as **integer minor units**, never floating point.
- Define rounding strategy once (document it) and apply centrally.
- A `Money` value object encapsulates currency + minor units + formatting hook.

### Single calculation layer
- All derived values computed in `services/calculation/` (or an approved domain
  use-case layer). **No duplicate calculation logic across screens.**
- Examples that MUST be centralized:
  - Net income = gross − deductions.
  - Monthly totals / category breakdowns.
  - Installment progress ("X of N", remaining) — payment-derived.
  - Revolving balance handling per cycle.
  - Savings progress (contributions − withdrawals), clamped.
  - Dashboard KPIs.

### Data integrity rules
- Expense status is explicit and modeled.
- Debt-linked expense ↔ exactly one debt payment; delete reverses exactly once
  (idempotent reversal).
- Savings current amount derived from ledger, never overwritten.
- **Immutable monthly snapshots** where required (closed months don't silently
  change); document snapshot policy.
- Auditability for sensitive changes (createdBy/updatedBy/timestamps) stored
  internally only (guard 02/14).

### Modeling
- Immutable models with copyWith; clear domain entities vs data DTOs.
- IDs are stable; foreign keys explicit (expense↔debt, contribution↔goal).

## Files or areas usually affected

- `services/calculation/`, `services/audit/`
- `features/**/data/` models + mappers
- `core/utils/`, `shared/formatters/`
- `docs/architecture/` (rounding, snapshot, audit policy)

## Common mistakes to prevent

- Floating-point money.
- Re-implementing totals in widgets.
- Mutable current balances overwritten directly.
- Non-idempotent reversal of debt-linked expenses.
- Editing closed-month snapshots.
- Surfacing audit fields in UI.

## Required review checklist

- [ ] Money = int minor units; rounding centralized + documented.
- [ ] All derived values from the calculation layer; no duplication.
- [ ] Debt-linked expense exactly-once + reversible.
- [ ] Savings/installment progress derived, clamped.
- [ ] Monthly snapshot policy honored.
- [ ] Audit fields internal only.

## Required output format

Router implementation/review format; include the calculation entry point used and
a worked example for any new derived value.

## Testing expectations

- Unit tests for every derived value (with edge cases: zero, negative deltas,
  rounding boundaries, max term).
- Idempotency tests for reversals.
- Snapshot immutability tests where applicable.
- Regression tests for dashboard KPIs (guard 16).

## Phase-gate impact

Any phase introducing derived values fails its gate without centralized
calculation + passing unit tests, or if money uses floating point.

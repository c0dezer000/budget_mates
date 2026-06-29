# .skill/08-debt-installment-revolving-guard.md

## Purpose

Keep **installment debt** and **revolving debt** fully separate at the data,
calculation, and UI levels. Never mix their fields or progress logic.

## When to use

- Any debt feature: list, type chooser, add/edit, detail, payment logging, cycle
  update, debt-linked expense, progress display.

## Rules to enforce

### Installment debt
Fields:
- Original purchase amount
- Fixed monthly installment
- Fixed term (N payments)
- First payment date
- **Payment-derived progress** ("X of N paid")
Rules:
- Progress is derived from logged payments, never manually set as a percentage.
- "X of N paid" and remaining balance computed in calculation service.

### Revolving debt
Fields:
- Current statement balance
- Minimum amount due
- Statement date
- Due date
- APR (if applicable)
- **Manual cycle update** of balance
Rules:
- Balance is user-updated per cycle; no installment "term"/"X of N" concept.
- Stale-balance nudges allowed (guard 13), framed calmly.

### Hard separation
- Never reuse installment fields on revolving debt or vice versa.
- Separate models (or a sealed type) so the compiler prevents mixing.
- Separate UI cards: `InstallmentDebtCard` vs `RevolvingDebtCard`.

### Debt-linked expense
- A debt-linked expense creates **exactly one** debt payment.
- Deleting/archiving that expense **reverses** the linked payment/progress
  exactly once (guard 11).
- All household-first rules apply (no attribution).

## Files or areas usually affected

- `features/debt/` (data/domain/presentation)
- `services/calculation/` (debt progress, remaining balance)
- Models: installment debt, revolving debt, debt payment

## Common mistakes to prevent

- Shared model that blurs the two types.
- Manually setting installment progress %.
- Adding "term"/"X of N" to revolving debt.
- Debt-linked expense creating zero or multiple payments.
- Delete not reversing linked progress.
- Attribution on debt records.

## Required review checklist

- [ ] Installment vs revolving modeled separately; fields never overlap.
- [ ] Installment progress payment-derived; "X of N" from calc service.
- [ ] Revolving uses manual cycle balance update.
- [ ] Debt-linked expense → exactly one payment; delete reverses once.
- [ ] No attribution; calm progress UI.

## Required output format

Router implementation/review format; include which debt type is affected and a
field list confirming no cross-contamination.

## Testing expectations

- Unit tests: installment progress derivation, remaining balance, revolving cycle
  update.
- **Debt type separation tests** (fields cannot mix).
- Integration tests: debt-linked expense create + delete reversal (idempotent).

## Phase-gate impact

Debt phase fails if the two debt types share fields, progress is not
payment-derived for installments, or linked-expense reversal is not exactly-once.

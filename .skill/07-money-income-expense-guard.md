# .skill/07-money-income-expense-guard.md

## Purpose

Govern household income and expense tracking with correct money handling,
household-first framing, explicit statuses, and centralized calculation.

## When to use

- Any income or expense feature: list, add, edit, delete/archive, filtering,
  summaries, status, categories.
- Any money formatting or money math touching income/expenses.

## Rules to enforce

### Money accuracy
- Store money as **integer minor units** (e.g. cents), never floating point.
- A single `Money` value object + centralized formatter; tabular figures in UI.
- Net income auto-derives from gross minus deductions in the calculation service
  — never re-implemented in a widget.

### Household-first
- All income/expenses are **household-level**. No "paid by", no per-partner
  totals, no attribution (guard 02).
- Copy: "Household expenses", "Added to household".

### Expense semantics
- **Expense status is explicit** (e.g. planned / due / paid / overdue) — defined
  once and shown with icon + label + color.
- Categories selected from a controlled list (CategoryPill); no free-form chaos.
- Month filtering and household summaries derive from the calculation service.

### Delete / archive
- Prefer **archive** over hard delete for financial integrity; deletes require
  confirmation and must reverse any derived/linked effects (e.g. debt-linked
  expenses — see guard 08/11).

### Calculation
- All derived values (net income, monthly totals, category breakdowns) come from
  the one calculation layer (guard 11). No duplicate math across screens.

## Files or areas usually affected

- `features/money/` (data/domain/presentation)
- `services/calculation/`
- `shared/formatters/`, `shared/status/`
- Models: income, expense, category

## Common mistakes to prevent

- Using `double` for money.
- Recomputing totals in widgets.
- Adding "paid by"/attribution.
- Implicit/ambiguous expense status.
- Hard delete that orphans linked debt payments.
- Free-text categories that break breakdowns.

## Required review checklist

- [ ] Money stored as int minor units; `Money` VO used.
- [ ] Formatting via central formatter; tabular figures.
- [ ] Net income from calculation service.
- [ ] No attribution / per-partner totals.
- [ ] Explicit status with icon + label + color.
- [ ] Delete/archive reverses linked effects + confirms.
- [ ] Month filter + summaries from calculation layer.

## Required output format

Router implementation/review format; for money math include a short worked
example (inputs → minor units → formatted output).

## Testing expectations

- Unit tests: net income, totals, category breakdown, rounding (banker's/defined
  rounding), formatting.
- Widget tests: add/edit forms, validation, status display.
- Integration tests: create/edit/archive flows; linked-expense reversal.

## Phase-gate impact

Money module phase fails if any floating-point money, duplicated calculation, or
attribution exists, or if calculation unit tests are missing/failing.

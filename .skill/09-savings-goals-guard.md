# .skill/09-savings-goals-guard.md

## Purpose

Govern shared household savings goals (including emergency fund) with accurate,
household-level progress and rewarding-but-calm completion behavior.

## When to use

- Savings dashboard, goal list/detail, add goal, add contribution, withdrawals,
  progress, completion state.

## Rules to enforce

1. **Household-level only.** No per-partner contribution comparison, no
   "who contributed more", no scoreboards (guard 02).
2. Money stored as minor units; progress and remaining computed in calculation
   service (guard 11). Tabular figures in UI.
3. Goal model: target amount, current amount (derived from contributions minus
   withdrawals), optional target date, optional category (e.g. emergency fund).
4. Contributions and withdrawals (if enabled) are ledger entries; current amount
   is derived, never directly overwritten.
5. Withdrawals only if the product allows; must be reversible in calculation and
   never push progress below zero.
6. **Completion state** at 100%: rewarding but not excessive. Use `AppSuccessPulse`
   / lightweight celebration. Under reduced motion, replace celebration with a
   calm fade (guard 23).
7. Copy: "Shared savings", "You're making progress" — never blame/comparison.

## Files or areas usually affected

- `features/savings/` (data/domain/presentation)
- `services/calculation/` (goal progress)
- Models: savings goal, contribution, withdrawal

## Common mistakes to prevent

- Per-partner contribution display/comparison.
- Overwriting current amount instead of deriving from ledger.
- Progress exceeding 100% or going negative.
- Excessive/childish completion animation; ignoring reduced-motion.
- Floating-point money.

## Required review checklist

- [ ] Household-level; no contribution comparison.
- [ ] Current amount derived from ledger via calc service.
- [ ] Progress clamped 0–100%; withdrawals safe.
- [ ] Completion celebration calm; reduced-motion fade fallback.
- [ ] Tabular figures; central formatter.

## Required output format

Router implementation/review format; note completion-state behavior and its
reduced-motion fallback.

## Testing expectations

- Unit tests: progress calculation, contributions, withdrawals, completion
  threshold, clamping.
- Widget tests: contribution flow, completion state, reduced-motion fallback.

## Phase-gate impact

Savings phase fails if progress is inaccurate, contributions are compared per
partner, or completion ignores reduced-motion.

# .skill/02-household-first-no-attribution-guard.md

## Purpose

Protect the core identity of the product: a **shared household finance app, not an
individual blame tracker.** This guard prevents any partner-level attribution,
comparison, or blame-based language from reaching the UI, and enforces calm,
supportive copy.

## When to use

- Any UI copy, label, screen, badge, summary, dashboard, notification, or report.
- Any data model or service that records who created/edited a record.
- Any feature touching income, expenses, debt, savings, receipts, or reports.
- Any onboarding or settings text.

## Rules to enforce

**Never surface in UI:**
- "Your money" / "My money"
- "Who spent this?" / "Paid by" / "Partner spent"
- "Your expense" / "Their expense"
- Per-partner spending totals
- Contribution scoreboards / partner comparison
- Any blame-based financial language

**Always prefer household-first language:**
- "Household expenses", "Added to household", "Shared savings"
- "Review before saving", "This may already be logged"
- "Saved on this device", "You're making progress"
- "This receipt has been added to household expenses"
- "Finances are better shared"

**Audit vs. UI separation:**
- Audit metadata (creator, editor, device, timestamp) MAY exist internally for
  integrity and sync.
- It MUST NOT be rendered as blame UI, per-partner totals, or comparisons.
- Any UI that needs a person reference should use neutral, household framing
  ("Added to household") rather than naming who.

**Calm finance:**
- No panic-red full-screen dashboards, no shaming wording, no aggressive warnings.
- Overdue/error uses calm clay tone with supportive copy and a clear next action.

## Files or areas usually affected

- All `features/**/presentation/` copy and widgets.
- `shared/widgets/`, `shared/status/`, `shared/formatters/`.
- `features/notifications/`, `features/settings/`, dashboard/report widgets.
- Data models with `createdBy`/`updatedBy` fields and their mappers.

## Common mistakes to prevent

- Adding a "Paid by" dropdown to expense or receipt forms.
- Showing "Partner A spent X / Partner B spent Y".
- Leaderboards, streak-shaming, or contribution percentages by person.
- Surfacing audit `createdBy` in list items or detail screens.
- Panic-red dashboards or "You overspent!" alarms.

## Required review checklist

- [ ] No banned phrases anywhere in copy (grep the diff).
- [ ] No per-partner totals, comparisons, or scoreboards.
- [ ] Receipt/expense forms never ask who paid.
- [ ] Audit metadata stays internal; not rendered as blame.
- [ ] Copy is calm, supportive, precise.
- [ ] Status colors avoid panic-red; overdue uses calm clay + next step.

## Required output format

Router review/implementation format. Include a short "Household-first audit"
note listing any person-reference fields touched and confirming they stay
internal.

## Testing expectations

- Add automated checks/tests asserting banned strings do not appear in rendered
  widgets for key screens.
- Widget tests confirm no "paid by"/attribution controls in expense and receipt
  flows.
- A no-attribution audit is a required item in Phase 11 SQA.

## Phase-gate impact

Any partner-attribution violation is a **P0 phase blocker**. No phase may pass its
gate with an attribution or blame-language violation present.

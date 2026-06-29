# .skill/13-notifications-reminders-guard.md

## Purpose

Deliver calm, useful household reminders — never noisy, never stressful, never
blame-based.

## When to use

- Daily summary, overdue/due-today/upcoming reminders, quiet hours, notification
  preferences, stale revolving balance nudges, payment/savings reminders.

## Rules to enforce

1. **One consolidated daily summary** is the default — not a stream of separate
   pings.
2. **Skip empty days:** if nothing is due/overdue/upcoming, send nothing.
3. Reminder buckets: Overdue, Due today, Upcoming — grouped, calm wording.
4. **Quiet hours** respected; no notifications during configured quiet window.
5. **Preferences** let the household tune categories and timing; defaults are
   conservative (calm).
6. Stale revolving-balance nudges are gentle ("Time to update this balance"),
   never alarming.
7. Household-first language only; never "your/partner" framing or blame
   (guard 02). No panic tone (Calm Finance Rule).
8. Notifications respect platform permission flows; degrade gracefully if denied.
9. In-app notification cards/badges use calm transitions (guard 23).

## Files or areas usually affected

- `features/notifications/` (data/domain/presentation)
- `services/` scheduling abstraction
- `features/settings/` notification preferences
- `shared/status/`, `shared/widgets/`

## Common mistakes to prevent

- Multiple separate notifications instead of one summary.
- Notifying on empty days.
- Ignoring quiet hours.
- Alarming/blaming wording.
- No preference controls.
- Animated notification badges that loop/distract.

## Required review checklist

- [ ] One consolidated daily summary; empty days skipped.
- [ ] Buckets grouped (overdue/due today/upcoming).
- [ ] Quiet hours + preferences honored.
- [ ] Calm, household-first copy.
- [ ] Graceful handling when permission denied.
- [ ] Calm in-app transitions.

## Required output format

Router implementation/review format; include the grouping/scheduling rule and an
example summary payload (sanitized, household-first copy).

## Testing expectations

- Unit tests: grouping/bucketing, empty-day skip, quiet-hours suppression.
- Tests for preference toggles affecting output.
- Notification grouping tests in Phase 7/11.

## Phase-gate impact

Notifications phase fails if it is noisy, notifies on empty days, ignores quiet
hours, or uses blame/panic language.

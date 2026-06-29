# .skill/10-receipt-scanning-expense-guard.md

## Purpose

Govern receipt scanning and auto expense logging so it is smart, secure,
review-first, and household-first. Receipts become normal household expenses and
never ask who paid.

## When to use

- Scan/upload receipt, OCR/parsing, detected-expense review, save, duplicate
  detection, not-an-expense handling, receipt attachment indicators, scan
  animations.

## Rules to enforce

### Flow
1. Scan with camera **or** upload a photo.
2. Show a calm analysis/loading/progress state.
3. OCR/parsing is **abstracted behind a `ReceiptParsingService`** interface
   (implementation e.g. on-device ML Kit text recognition — confirm in Phase 4).
4. Detect whether the receipt is an expense.
5. Suggest merchant / date / amount / category.
6. **User reviews and edits before saving — never auto-save.**
7. Save as a normal **household** expense (guard 07).
8. Duplicate detection warns ("This may already be logged").
9. Not-an-expense handling (discard / mark not an expense).
10. Offline/save-pending behavior if supported (guard 12).

### Household-first & privacy
- **Never ask who paid; never attach to a partner** (guard 02).
- Receipt images handled securely: stored in app-private storage, not world
  readable; consider encryption-at-rest; respect export/delete (guard 14).
- Strip/avoid leaking sensitive data; do not send images to third parties without
  explicit, documented consent (prefer on-device OCR).

### Money & data
- Detected amount parsed to integer minor units (guard 07/11).
- Saved expense is indistinguishable in behavior from a manual expense, plus a
  receipt attachment indicator.

### Animation
- Scanner line, analysis checklist, detected-result and duplicate-warning
  entrances are calm, fast, reduced-motion safe, and **never delay** review or
  save (guard 23).

## Files or areas usually affected

- `features/receipts/` (data/domain/presentation)
- `services/receipt_parsing/`
- `core/storage/` (secure image storage)
- `features/money/` (resulting expense), `shared/animations/`

## Common mistakes to prevent

- Auto-saving without review.
- Asking who paid / attributing to a partner.
- Sending images to external OCR without consent/documentation.
- Storing receipts in shared/public storage.
- Parsing amounts into floating point.
- Animations that block saving or distract.
- No duplicate / not-an-expense handling.

## Required review checklist

- [ ] No auto-save; review + edit required.
- [ ] No "who paid" anywhere.
- [ ] OCR behind a service interface.
- [ ] Duplicate detection + not-an-expense handling present.
- [ ] Images stored securely; export/delete honored.
- [ ] Amount → minor units; saved as household expense.
- [ ] Scan motion calm, reduced-motion safe, non-blocking.

## Required output format

Router implementation/review format; include a privacy note (where images are
stored, what leaves the device).

## Testing expectations

- Unit tests: amount parsing, duplicate detection logic.
- Widget tests: review/edit screen, duplicate warning, not-an-expense path,
  reduced-motion scan states.
- Integration tests: scan → review → save → appears as household expense; error
  and offline-pending states.

## Phase-gate impact

Receipt phase fails if it ever auto-saves, asks who paid, mishandles images, or
lacks duplicate/not-an-expense handling and their tests.

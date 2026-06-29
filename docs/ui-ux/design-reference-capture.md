# Design Reference Capture — `ref/Household Finance - Design Direction.html`

> Source-of-truth item #3 (exported HTML design reference). This file **captures**
> the exact values extracted from that HTML so the `.skill` guards reference real
> tokens, not approximations. The HTML is a **visual/spec reference**; translate
> its visual language into clean Flutter widgets — do not port its DOM/RN code.

## Status
- Reference exists at: `ref/Household Finance - Design Direction.html`
- Captured on: 2026-06-29
- Nature: full design-direction document (vision, principles, IA, design system,
  screen-by-screen, components, form rules, a11y, UX risks, implementation notes,
  next steps).

---

## ⚠️ Conflict to honor (per `.skill/01`)
The reference's implementation section is **"React Native Implementation Notes"**,
but the approved tech stack is **Flutter/Dart**. Flutter wins (higher-priority
source). RN-specific notes (StyleSheet, RN navigation, component structure) must
be **translated** to Flutter equivalents (ThemeExtension tokens, `go_router`,
Riverpod), never copied. Visual intent is authoritative; RN mechanics are not.

---

## Typography
- **Primary font:** `Figtree` (Google Fonts).
- **Icon font:** `Material Symbols Rounded`.
- **Type scale labels:** Display · Title · Body · Caption (see HTML
  "TYPE SCALE · FIGTREE" section for full ramp; observed heading sizes range
  ~54 / 32 / 31 / 25 / 22 / 19 / 17 / 15.5 / 14.5 px with tight negative
  letter-spacing on large headings).
- **Money:** tabular figures (`FontFeature.tabularFigures()`) — used throughout.

## Spacing & shape
- **Spacing base:** 4px system.
- **Radius & elevation:** rounded cards/buttons with soft, low shadows (see
  "RADIUS & ELEVATION" section).

---

## Color palette (exact hex from the HTML)

### Light theme (default)
| Token (semantic) | Hex | Notes |
|---|---|---|
| Primary (violet) | `#5E54C9` | brand primary |
| Primary pressed/dark | `#4F45B5` | on-lavender text / pressed |
| Primary tint (lavender surface) | `#ECEAFB` | selected / info surface |
| Lavender tints | `#E4E0FA`, `#D8D2F4` | chips, fills |
| Accent (coral) | `#E8825B` | accent / income highlight |
| Coral soft bg | `#FBEBE2` | coral/clay soft background |
| Positive (sage) | `#3F9C7C` / `#2E7D62` | trust / positive |
| Sage soft bg | `#E6F2EC`, `#BFE0D0` | positive surface |
| Due-soon (amber) | `#C98A2E` / `#A9741F` / `#7A5713` | due-soon text/strong |
| Amber soft bg | `#FDF1DC`, `#F1DEB4` | due-soon surface |
| Overdue/Error (clay) | `#C25744` / `#B24634` / `#C0664A` | calm, not panic-red |
| Canvas (warm off-white) | `#FBF8F3` | app background / surface |
| Cream surfaces | `#ECE6DC`, `#EFE9E0`, `#EFEAE2`, `#EDE7DD`, `#F6F1EA` | grouped surfaces |
| Card border | `#E7DFD3` | hairline borders |
| Divider / subtle border | `#EBE4DA`, `#E0D8CC` | dividers |
| Text primary | `#221E26` | near-black warm |
| Text secondary | `#43404A` | |
| Text tertiary | `#6B6470` | |
| Text muted/placeholder | `#9A9298` | |
| Disabled | `#B7B0B8`, `#B6AFC0` | |

### Dark theme (already designed — upgrade "readiness" to "supported")
| Token | Hex |
|---|---|
| Background / surfaces | `#17141B`, `#1b181f`, `#221E2A`, `#2A2630`, `#332E3C` |
| Primary (violet, lightened) | `#A99CF5` |
| Text primary | `#F2EFF5` |
| Text secondary | `#B6AFC0` |
| Violet tint | `#E4E0FA` |

> Define both themes as `ThemeExtension`s in Phase 0/1. Dark mode is a designed
> requirement, not just "readiness".

---

## Product / UX principles (validate `.skill/02`, `04`)
From the HTML's "UI/UX Design Vision" and "Product Experience Principles":
- Calm by default · Household-first · Supportive voice · Trustworthy & precise
- Household-first, never individual-first
- Clear visibility **without blame**
- Simple forms, strong validation
- **Installment ≠ Revolving**
- Uncluttered surfaces
- Due dates & goals are unmistakable
- Status badges: **icon + label + color, never color alone**

## Screen inventory (validate `.skill/06` + phase plan)
Onboarding ("A calm place for two", "Money, together —", "Name your household",
"Invite your partner", "Choose your currency", "One calm reminder",
"Your money stays …" privacy screen) · Dashboard · Money (Income & Expenses; Add
income; Add expense) · Debt ("What type of debt"; New installment debt; New
revolving debt) · Savings (Add contribution; "You did it," completion) ·
Notifications & Settings · Receipt Scanning & Auto Expense Logging ("Add to
household"; "Expense saved").

## UX risks called out by the reference (map to guards & Risk Register)
- "Two debt types blur together" → `.skill/08`
- "I paid my card, why didn't the balance drop?" → `.skill/08`/`11`
- "Manual balances drift out of date" → `.skill/13` stale-balance nudge
- "Debt payment counted twice" → `.skill/11` exactly-once + reversal
- "Finance apps raise stress & blame" → `.skill/02` + Calm Finance Rule
- "Notification fatigue" → `.skill/13` one consolidated summary

## Copy review note
Onboarding heading "Your money stays …" reads as **household privacy** (vs the
outside world), not partner attribution. Keep intent but confirm final wording
against `.skill/02` banned-phrase list before implementation.

---

# Phase-1 Implementation Spec (exact values)

> Deep extraction from the HTML for pixel-faithful Phase-1 build. Values are the
> reference's own measurements; round to the nearest token, do not invent new
> ones. Translate to Flutter `ThemeExtension`s + reusable widgets (`.skill/04`,
> `21`, `22`).

## Type scale (Figtree) — `size/weight`
Representative ramp shown in the reference:

| Token | Size / Weight | Use |
|---|---|---|
| Display | 34 / 700 | hero / screen titles (tight letter-spacing ≈ -0.03em) |
| KPI | 26 / 600 | dashboard KPI numbers (tabular) |
| Body | 15 / 400 | default body text |
| Label | 13 / 500 | field labels, secondary |
| Micro | 11 / 700 | badges, captions, eyebrow (often +letter-spacing) |

In-screen heading sizes observed (map into the scale, don't add tokens): 54
(marketing hero), 31/25 (onboarding titles), 22 (section), 19 (sheet title), 17
(card title). Large headings use negative letter-spacing (-0.02 to -0.035em).
**Money/KPIs use tabular figures** (`font-variant-numeric: tabular-nums` →
`FontFeature.tabularFigures()`).

## Spacing scale — 4px base
`4 · 8 · 12 · 16 · 20 · 24 · 32` (confirmed from the SPACING swatches). Suggested
tokens: `xs=4, sm=8, md=12, lg=16, xl=20, xxl=24, xxxl=32`.

## Radius scale
| Token | px | Use |
|---|---|---|
| radiusXs | 10 | inner chips, small controls |
| radiusSm | 12 | small cards, tiles |
| radiusMd | 14 | **buttons, inputs, fields** |
| radiusLg | 16 | **cards** |
| radiusXl | 18–20 | large cards, list cards |
| radiusSheet | 22–32 | bottom-sheet top corners |
| radiusBadge | 99 | status/type badges, toggles |
| radiusPill | 999 | chips, pills, segmented, FAB |

## Elevation / shadow tokens (exact)
| Token | Value |
|---|---|
| card (resting) | `0 1px 2px rgba(34,30,38,.05), 0 10px 24px -14px rgba(34,30,38,.22)` |
| card (raised) | `0 8px 18px -6px rgba(34,30,38,.16), 0 24px 50px -18px rgba(34,30,38,.28)` |
| primary button (violet glow) | `0 10px 18px -8px rgba(94,84,201,.7)` (rest `…,.6`) |
| focus ring | `0 0 0 3px rgba(94,84,201,.12)` |
| sheet / overlay | `0 30px 55px -34px rgba(34,30,38,.5)` |

> Flutter note: translate multi-layer CSS shadows to a `List<BoxShadow>`; the
> "violet glow" is the primary CTA's signature.

## Component specs

### Buttons (`AppButton`)
- Variants: **Primary** (violet `#5E54C9`, white text, glow shadow, radius 14),
  **Secondary** (surface + `#E7DFD3` border), **Tertiary** (text/ghost, violet
  label), **Destructive** (clay `#C25744`).
- Height: **primary ≈ 52px**; compact/secondary ≈ 42px. Full-width primary CTA.
- One primary action per screen (`.skill/04`/`06`).

### Inputs (`AppInput` / `CurrencyInput`)
- Height ≈ **54px**, radius 14, surface fill, `#E7DFD3` border; focus = violet
  border + focus-ring shadow.
- Currency input: prominent amount, tabular figures, minor-units backing
  (`.skill/07`/`11`).
- Form rules present in reference: Required fields, Validation messages, Money
  input, Date input, **Debt type selection & conditional fields**, Submit states,
  Success feedback, Error feedback.

### Badges (`StatusBadge` / `TypeBadge`) — icon + label + color, never color alone
| Group | Labels | Color family |
|---|---|---|
| Expense status | Paid, Pending, Overdue | sage `#3F9C7C` / amber `#C98A2E` / clay `#C25744` (soft bg `#E6F2EC`/`#FDF1DC`/`#FBEBE2`) |
| Debt type | Installment, Revolving | violet `#5E54C9` tints (`#ECEAFB`) |
| Money flow | Income, Expense | sage / coral `#E8825B` |
| Sync | Sync pending (+ Synced/Offline) | muted `#9A9298` / sage |
- Badge height ≈ 30px, radius 99 (pill), Micro 11/700 label + leading icon.

### Toggles / segmented
- Toggle ≈ 44×26, radius 99 (on = `#5E54C9`).
- Segmented control height ≈ 42px (Money income/expense switch).

### Touch targets
- **Minimum 44px** for all interactive elements incl. chips, toggles, list-row
  affordances (explicitly stated in the reference).

## Motion mapped from the reference (obey `.skill/23`)
The HTML uses three demo animations — classify before porting:
- `sparkle` → **success feedback** inspiration → implement as `AppSuccessPulse`
  (savings "You did it,", "Expense saved"). Subtle, slow token; reduced-motion =
  fade. Do **not** port a 1–2s looping sparkle into the app.
- `growBar` → **progress fill** (debt/savings progress bars). Standard duration;
  reduced-motion = instant/static fill.
- `floatY` → **decorative doc-only** float; **do not port** to the app.

## Receipt scanning flow (copy + states, `.skill/10`)
1. Entry: **"Scan receipt"** (highlighted in Add menu) — "Scan a receipt and
   we'll prefill the expense."
2. Capture: **"Scan with camera"** / upload — "Scan receipt · camera or upload."
3. Analysis (calm): **"Reading receipt" / "Reading total"** — "Reading · calm
   analysis state."
4. Review: **"Review expense" / "Detected as expense"** — "Review · editable,
   prominent amount." (Never auto-save.)
5. Save: **"Add to household"** → **"Expense saved"**, **"Scan another receipt"**,
   expense gets a **"Scanned" badge**.
6. Duplicate: **"This may already be logged" / "Review possible duplicate"** —
   matches same merchant and amount.

## Per-screen component breakdown (for Phase 1 scaffolds → later phases)
| Screen (reference) | Key components |
|---|---|
| Onboarding (Welcome → Name household → Invite → Currency → Reminder → Privacy) | OnboardingLayout, ProgressDots, AppInput, InviteLinkCard, CurrencyOptionCard, PrivacyReassuranceCard, AppButton |
| Dashboard | DashboardKpiCard, HouseholdHealthCard, CategoryBreakdownCard, DebtSnapshotCard, SavingsSnapshotCard, SyncStatusBanner |
| Money · Income & Expenses | MoneySegmentedControl, MonthSelector, Income/ExpenseListItem, MoneySummaryCard, ExpenseStatusBadge, CategoryPill; Add income / Add expense bottom sheets (CurrencyInput, DatePickerField) |
| Debt | "What type of debt" DebtTypeChooser, InstallmentDebtCard, RevolvingDebtCard, DebtProgressBar; New installment / New revolving sheets (conditional fields) |
| Savings | SavingsGoalCard, EmergencyFundCard, GoalProgressBar, QuickAmountChip, "Add contribution" sheet, "You did it," GoalCompletionState (AppSuccessPulse) |
| Notifications & Settings | NotificationSummaryCard, ReminderBucket, NotificationPreferenceRow, QuietHoursPicker, PrivacySettingRow |
| Receipt Scanning | ScanActionButton, ReceiptScanFrame (camera/upload), ReceiptAnalysisChecklist, ReceiptScannerLine, DetectedExpenseCard, ReviewDetectedField, DuplicateReceiptWarningCard, ReceiptAttachmentIndicator ("Scanned" badge) |

> All of the above are **candidates** evaluated against the reuse rule
> (`.skill/22`); design-system primitives (AppButton/AppInput/AppCard/StatusBadge/
> AppBottomSheet) are built first in Phase 1, feature cards extracted per phase.

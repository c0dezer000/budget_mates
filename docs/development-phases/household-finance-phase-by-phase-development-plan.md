# Household Finance Mobile App — Phase-by-Phase Development Plan

> This document is binding. It is source-of-truth item #5 (see
> `.skill/00-household-finance-skill-router.md`). No phase may advance until the
> previous phase passes its phase gate (see
> `.skill/20-phase-by-phase-development-guard.md`).
>
> **This plan is the binding scope; the live phase state lives in
> `docs/development-phases/phase-status.md`** (the tracker the router header reads
> for its `Current phase:` and `Phase status & completed work:` fields).

---

## Executive Summary

We are building a production-grade **shared household finance mobile app** in
Flutter/Dart for Android and iOS. The app helps a household track income,
expenses, receipt scanning + auto expense logging, installment debt, revolving
debt, savings goals, notifications/reminders, household dashboards, offline/sync
states, and data export/privacy.

The product is **household-first**: it shows household-level finances only, never
partner-level attribution, comparison, or blame. The experience is calm,
trustworthy, precise, modern, and mobile-first. Development proceeds strictly
phase by phase; each phase is completed, tested, reviewed, documented, and
approved before the next begins.

---

## Tech Stack

- **Framework:** Flutter (stable channel)
- **Language:** Dart
- **Targets:** Android, iOS (Web = quick layout preview only)
- **State management:** Riverpod (`flutter_riverpod`) — single approach app-wide
- **Navigation:** `go_router`
- **Local persistence:** Drift (SQLite) for relational financial data;
  `flutter_secure_storage` for secrets; `shared_preferences` for light prefs
- **Immutability:** `freezed`/sealed classes + copyWith
- **Money:** integer minor units + `Money` value object + `intl` formatting
- **Receipt OCR:** abstracted `ReceiptParsingService` (candidate: on-device ML Kit
  text recognition — confirm Phase 4)
- **Animation:** Flutter-native first; Lottie (success/empty) and Rive (advanced)
  only with justification
- **Testing:** `flutter_test`, `integration_test`, mocktail/mockito
- **Lints:** `flutter_lints` + project rules; `dart format`

> Package versions are pinned during Phase 0 and recorded in
> `docs/architecture/`. No animation or heavy package is added without
> documented justification.

---

## Product Rules

1. **Household-First Rule** — household-level finances only; no partner
   attribution, comparison, or scoreboards. Audit metadata internal only.
2. **Calm Finance Rule** — no panic, no shame; calm, supportive, precise copy and
   color (no panic-red dashboards).
3. **Money Accuracy Rule** — money stored as integer minor units, never floating
   point; centralized formatting; tabular figures; derived values from one
   calculation layer.
4. **Installment vs Revolving Debt Rule** — keep the two debt types fully
   separate; never mix fields.
5. **Receipt Scanning Rule** — never auto-save without review; never ask who paid;
   secure image handling; duplicate + not-an-expense handling.
6. **Reduced-Motion Rule** — respect OS reduced-motion; keep essential feedback,
   remove decorative motion.

Banned UI language: "Your money", "My money", "Who spent this?", "Paid by",
"Partner spent", "Your/Their expense", per-partner totals, contribution
scoreboards, partner comparison.

Preferred language: "Household expenses", "Added to household", "Shared savings",
"Review before saving", "This may already be logged", "Saved on this device",
"You're making progress", "Finances are better shared".

---

## Design Rules

> Exact tokens extracted from the exported HTML reference are captured in
> `docs/ui-ux/design-reference-capture.md`. Note: the HTML's implementation notes
> assume **React Native**; the approved stack is **Flutter** — translate, don't
> copy (see `.skill/01`).

- Warm cream/off-white canvas (`#FBF8F3`); soft cream surface cards.
- Soft violet primary (`#5E54C9`); coral accent (`#E8825B`); sage positive
  (`#3F9C7C`); amber due-soon (`#C98A2E`); clay overdue/error (`#C25744`, calm,
  not panic-red); lavender selected (`#ECEAFB`).
- **Font: Figtree**; icons: Material Symbols Rounded.
- **Dark mode is designed** (full dark palette in the reference) — ship light +
  dark `ThemeExtension`s.
- Rounded cards/buttons; soft shadows; clean typography; **tabular figures for
  money**.
- Status shown with **icon + label + color**.
- 4px spacing system; 44px min touch targets.
- One primary action per screen; bottom sheets for Add flows.
- Friendly empty/loading/error/offline states.
- Accessibility-friendly contrast + semantic labels; dark-mode readiness.
- All styling from centralized tokens (see `.skill/04` and `.skill/21`).

---

## Animation and Motion UX Rules

- Purposeful, fast, subtle, smooth, performance-safe, calm.
- Flutter-native first; Lottie/Rive only with justification.
- Motion tokens: fast 120–180ms, standard 200–300ms, slow 350–500ms; standard +
  emphasized easing; reduced-motion fade fallback; decorative loops disallowed
  (bounded scanner line is the only exception).
- Reduced motion respected; essential feedback (loading/success/error/sync/
  progress/completion) preserved.
- 60fps target; never block input; never delay save/navigation; test on real
  device. (See `.skill/23`.)

---

## Architecture Rules

- Feature-first structure: `data` / `domain` / `presentation` per feature.
- Presentation never touches data sources directly.
- Business/money logic in domain/services, never widgets.
- Centralized design + motion tokens; no hardcoded styling.
- Single state-management approach (Riverpod).
- Consistent error/loading/empty/offline states.
- Optimized list rendering; SafeArea; keyboard-safe forms; bottom-sheet Add flows.
- Single ownership per functionality; no duplication (see `.skill/05`, `18`).

---

## Reusable Component Strategy

- 1× → local; 2× → consider; 3×+ → extract; design-system/critical (money,
  status, navigation, input, validation, privacy, animation) → reusable from the
  start.
- Reuse/extend before create; feature-local until used by 2+ features, then
  promote to `shared/`.
- Typed props; no unrelated business logic; no premature abstraction. (See
  `.skill/22`.)

---

## Phase Gate Rules

A phase advances only when ALL are true (see `.skill/20`):

- Feature scope, screens, components, validations complete
- Required animations + reduced-motion behavior implemented where applicable
- Unit / widget / integration tests passing (as applicable)
- Manual QA + SQA checklists complete
- No known P0/P1 defects
- Documentation updated; code reviewed
- No duplicate functionality; reusable-component strategy followed
- Design-system + animation consistency confirmed
- Product rules confirmed; no partner-attribution violation
- Phase marked complete

---

## Phase Overview Table

| Phase | Name | Goal (short) | Gate focus |
|------|------|--------------|------------|
| 0 | Product Finalization & Technical Foundation | Lock stack, tokens, motion, strategy, skills | Docs + tokens + skills approved; no feature code |
| 1 | App Shell, Navigation, Design System, Base Motion | Core shell + reusable UI + base motion | Nav works; tokens + motion applied; reduced-motion |
| 2 | Household & Onboarding | Create/join household + setup | Onboarding complete; no attribution; tests |
| 3 | Money: Income & Expenses | Household income/expense tracking | Calc correct; no attribution; form/status motion |
| 4 | Receipt Scanning & Auto Expense | Smart, review-first receipt logging | No auto-save/who-paid; secure; tests |
| 5 | Debt: Installment & Revolving | Separate debt tracking | Types never mix; reversal exactly-once |
| 6 | Savings Goals | Shared household goals | Household-level; calm completion; reduced-motion |
| 7 | Notifications & Reminders | Calm consolidated reminders | One summary; quiet hours; grouping tests |
| 8 | Offline Sync & Reliability | Local-first + sync states | No dup/loss; visible sync; conflict rules |
| 9 | Security, Privacy & Audit | Production-grade privacy/security | Secrets safe; export/delete; audit internal |
| 10 | Reports, Dashboard, Analytics | Household summaries | Accurate KPIs from calc layer; household-only |
| 11 | QA, SQA & UAT | Validate whole app | No P0/P1; a11y + motion verified; UAT signoff |
| 12 | Production Readiness & Release | Ship | Checklist complete; signed build on device |
| 13 | Theme Selection & Personalization | User-selectable themes (post-1.0) | Themes persist; contrast-safe; reduced-motion switch; no feature regressions |

---

## Detailed Phase Plan

Each phase below follows the same structure: Goal · Scope (incl./excl.) · Required
screens · Components · Data models · Services/Providers · Validations · Tests ·
Animation/Motion · Manual QA · SQA · Acceptance criteria · Definition of done ·
Exit criteria · Risks · Developer notes.

### Phase 0 — Product Finalization and Technical Foundation
- **Goal:** Finalize product direction, architecture, folder structure, styling
  strategy, design + motion tokens, reusable component strategy, testing baseline,
  and dev rules before feature coding.
- **Included:** Confirm Flutter/Dart stack; confirm utility-first/token styling
  approach (ThemeExtension + in-house utilities, see `.skill/21`); confirm state
  management (Riverpod); navigation (`go_router`); local DB (Drift) +
  secure storage; API strategy (contract-first, local-first); folder structure;
  design token plan; motion token plan; reusable component strategy; base
  component plan; motion principles; when native vs Lottie/Rive; reduced-motion
  behavior; animation testing expectations; animation performance rules; lint +
  format rules; testing baseline + coverage targets; environment strategy; phase
  documentation; install `.skill` system; Definition of Ready + Done.
- **Excluded:** Any feature implementation, screen code, backend, migrations.
- **Required screens:** None (foundation only).
- **Components:** None implemented; component + animation candidate lists drafted.
- **Data models:** None implemented; modeling conventions documented (minor units,
  immutability, audit-internal).
- **Services/Providers:** None implemented; service boundaries defined
  (calculation, sync, audit, receipt_parsing).
- **Validations:** Validation conventions documented (one validators home).
- **Tests:** Testing baseline + sample test harness; CI runs `flutter analyze` +
  `flutter test`.
- **Animation/Motion:** Motion tokens documented; reduced-motion strategy defined;
  no animations built.
- **Manual QA:** Verify project builds; lint/format clean; skills present; docs
  render.
- **SQA:** Review docs for completeness against this plan; confirm no banned
  language in templates.
- **Acceptance criteria:** All Phase 0 docs exist and are approved; `.skill`
  installed; tokens + motion documented; no feature code; no unjustified packages.
- **Definition of done:** Exit criteria below all met + approved.
- **Exit criteria:** Architecture documented; styling approach documented; design
  tokens finalized; motion tokens documented; reduced-motion rules documented;
  animation package decision documented; reusable component strategy approved;
  folder structure approved; testing baseline approved; phase docs created; skills
  installed; no animation package added without justification; no feature dev
  started without approval.
- **Risks:** Scope creep into features; over-engineering tokens; premature package
  choices.
- **Developer notes:** This phase produces docs + config + scaffolding only. Use
  the Phase 0 checklist at the end of this plan.

### Phase 1 — App Shell, Navigation, Design System, and Base Motion
- **Goal:** Core app shell, reusable UI system, base mobile motion.
- **Included:** App shell; bottom navigation; center Add action; SafeArea; global
  theme provider; typography; buttons; cards; inputs; badges; status labels;
  empty/loading/error states; offline/sync banners; bottom sheet wrapper; basic
  screen scaffolds; button press feedback; sheet transition; status transition;
  loading/empty/error motion rules; reduced-motion wrapper.
- **Excluded:** Any feature business logic.
- **Required screens:** Home shell, Money shell, Add menu shell, Debt shell,
  Savings shell, Settings shell.
- **Components (evaluate):** AppShell, AppScaffold, BottomNav, CenterAddButton,
  AppButton, AppCard, AppInput, AppBadge, StatusBadge, EmptyState, LoadingState,
  ErrorState, SyncStatusBanner, AppBottomSheet, AppFadeIn, AppSlideFadeIn,
  AppPressedScale, AppAnimatedSwitcher, ReducedMotionWrapper.
- **Data models:** None (UI scaffolds; placeholder view-state only).
- **Services/Providers:** Theme provider; navigation/router config; reduced-motion
  provider.
- **Validations:** N/A (no forms with business rules yet); input component
  supports validation API.
- **Tests:** Widget tests for shell, nav, each design-system component + states;
  reduced-motion wrapper test.
- **Animation/Motion:** Press scale (fast); sheet transition (standard); status
  switcher (fade); reduced-motion fallbacks.
- **Manual QA:** Navigate all shells; open Add menu/sheet; toggle reduced motion;
  check on small phone + tablet; SafeArea + keyboard.
- **SQA:** Token usage audit (no literals); no banned language; visual match to
  mockups/HTML.
- **Acceptance criteria:** Nav works; base screens render; tokens + motion
  applied; reduced-motion fallback works; no excessive motion; visual direction
  matches.
- **Definition of done / Exit criteria:** Navigation works; base screens render;
  design-system widgets reusable where appropriate; theme + motion tokens applied;
  core animations smooth; reduced-motion fallback works; no excessive animation; no
  feature business logic; UI matches mockup + HTML direction.
- **Risks:** Premature components; hardcoded styling sneaking in; over-animation.
- **Developer notes:** Establish the token-backed utility layer here in earnest.

### Phase 2 — Household and Onboarding Flow
- **Goal:** Create or join a household and complete initial setup.
- **Included:** Welcome; create household; invite partner; currency setup;
  notification setup; privacy reassurance; pending invite state; household-first
  copy; smooth onboarding transitions; subtle card/form transitions;
  reduced-motion-safe behavior.
- **Excluded:** Money/debt/savings/receipt features.
- **Required screens:** Welcome, Create Household, Invite Partner, Currency Setup,
  Notification Setup, Privacy Reassurance, Pending Invite.
- **Components (evaluate):** OnboardingLayout, ProgressDots, InviteLinkCard,
  CurrencyOptionCard, PrivacyReassuranceCard.
- **Data models:** Household, Member, Role, Invite, Currency preference (audit
  internal).
- **Services/Providers:** Household repository (local-first), onboarding
  controller, currency provider.
- **Validations:** Household name required; valid currency selected; invite
  generation valid; idempotent household creation.
- **Tests:** Widget tests for each onboarding screen + flow; unit tests for
  household creation + currency persistence; no-attribution check.
- **Animation/Motion:** Step transitions (standard); progress dots; reduced-motion
  fades.
- **Manual QA:** Complete onboarding end-to-end; verify currency stored; verify
  pending invite; reduced motion.
- **SQA:** No partner attribution; calm privacy copy; status labels accurate.
- **Acceptance criteria / Exit criteria:** User completes onboarding; currency
  stored correctly; household setup stored correctly; no partner-level
  attribution; UI matches direction; onboarding motion smooth but not distracting;
  reduced-motion fallback works; widget tests cover the flow.
- **Risks:** Invite/identity complexity; attribution creep in "invite partner".
- **Developer notes:** "Invite partner" is about joining a shared household, never
  about tracking who-does-what.

### Phase 3 — Money Module: Income and Expenses
- **Goal:** Household-level income and expense tracking.
- **Included:** Money hub; income list; expense list; add/edit income; add/edit
  expense; delete/archive rules; category selection; expense status; month
  filtering; net income calculation; household summaries; smooth list
  insertion/update; form validation animation; status badge transitions.
- **Excluded:** Receipts (Phase 4); debt-linked expense logic beyond model hooks.
- **Required screens:** Money Hub, Income List, Expense List, Add/Edit Income,
  Add/Edit Expense, (filters as sheets).
- **Components (evaluate):** MoneySegmentedControl, MonthSelector, IncomeListItem,
  ExpenseListItem, MoneySummaryCard, CategoryPill, CurrencyInput, DatePickerField,
  ExpenseStatusBadge.
- **Data models:** Income, Expense, Category, (Money VO).
- **Services/Providers:** CalculationService (net income, totals, breakdowns),
  money/expense repositories, money providers.
- **Validations:** Amount > 0 (minor units); valid category; valid date; required
  fields; deductions ≤ gross.
- **Tests:** Unit (net income, totals, category breakdown, rounding, formatting);
  widget (add/edit forms, validation, status); integration (create/edit/archive,
  linked-expense reversal hook).
- **Animation/Motion:** List insertion (subtle slide+fade); status transitions;
  form validation feedback (calm); reduced-motion fades.
- **Manual QA:** CRUD income/expense; month filter; verify net income; archive vs
  delete; reduced motion.
- **SQA:** No attribution/per-partner totals; minor-units money; calc-layer usage;
  tabular figures.
- **Acceptance criteria / Exit criteria:** Income/expenses created, viewed,
  edited, safely removed; net income correct; status works; categories work; no
  attribution; calm smooth feedback; clear status transitions; unit tests cover
  calculations; widget tests cover forms; integration tests cover save/edit.
- **Risks:** Floating-point money; duplicated totals in widgets.
- **Developer notes:** Establish CalculationService as the single math owner now.

### Phase 4 — Receipt Scanning and Auto Expense Logging
- **Goal:** Smart receipt scanning that detects and logs household expenses
  (review-first).
- **Included:** Add-menu "Scan receipt"; scan screen; upload photo; camera flow;
  analysis/loading state; OCR/parsing service abstraction; detected-expense review;
  editable detected fields; save; duplicate warning; not-an-expense handling;
  receipt attachment indicator; offline/save-pending if supported; scanner-line
  animation; receipt-preview transition; analysis checklist progress; detected
  result transition; duplicate-warning entrance; save confirmation; reduced-motion
  fallback for all scan motion.
- **Excluded:** Third-party cloud OCR without documented consent (prefer
  on-device).
- **Required screens:** Scan Receipt, Receipt Preview/Analysis, Detected Expense
  Review, Duplicate Warning, Save Confirmation.
- **Components (evaluate):** ReceiptScanFrame, ReceiptPreviewCard,
  ReceiptAnalysisChecklist, DetectedExpenseCard, DuplicateReceiptWarningCard,
  ReceiptAttachmentIndicator, ScanActionButton, ReviewDetectedField,
  ReceiptScannerLine, ChecklistStepAnimation.
- **Data models:** Receipt, ReceiptImageRef, DetectedExpense (maps to Expense),
  duplicate-detection key.
- **Services/Providers:** ReceiptParsingService (interface + impl), secure image
  storage, receipt controller, expense repository (reused from Phase 3).
- **Validations:** Editable fields validated like manual expense; amount → minor
  units; duplicate key computed; not-an-expense path.
- **Tests:** Unit (amount parsing, duplicate detection); widget (review/edit,
  duplicate warning, not-an-expense, reduced-motion scan states); integration
  (scan→review→save→appears as household expense; error; offline-pending).
- **Animation/Motion:** Scanner line (bounded, non-blocking); checklist steps;
  detected/duplicate entrances (standard); save confirmation (slow);
  reduced-motion = static progress.
- **Manual QA:** Scan + upload; edit fields; trigger duplicate; mark not-an-expense;
  offline; reduced motion; confirm secure storage.
- **SQA:** Never auto-saves; never asks who paid; images private; export/delete
  honored.
- **Acceptance criteria / Exit criteria:** Never auto-saves without review;
  extracted fields editable; saved receipt becomes a normal household expense;
  duplicate detection tested; not-an-expense state exists; never asks who paid;
  images handled securely; scan motion modern but calm + non-distracting + non-
  blocking; reduced-motion fallback works; tests cover scan/review/save/duplicate/
  error/animation states.
- **Risks:** OCR accuracy; privacy of images; animation blocking save.
- **Developer notes:** Keep parsing behind the service interface so the OCR engine
  can change without UI rework.

### Phase 5 — Debt Module: Installment and Revolving
- **Goal:** Debt tracking with installment and revolving kept fully separate.
- **Included:** Debt list; debt type chooser; add installment; add revolving;
  installment detail; revolving detail; installment payment logging; revolving
  cycle update; debt-linked expense; payment-derived installment progress; manual
  revolving balance update; smooth debt card transitions; progress indicator
  animation; reduced-motion-safe progress.
- **Excluded:** Mixing debt-type fields (forbidden).
- **Required screens:** Debt List, Debt Type Chooser, Add Installment, Add
  Revolving, Installment Detail, Revolving Detail, Log Payment, Update Cycle.
- **Components (evaluate):** DebtTypeChooser, DebtCard, InstallmentDebtCard,
  RevolvingDebtCard, DebtProgressBar, DebtPaymentListItem, RevolvingCycleUpdateCard.
- **Data models:** InstallmentDebt, RevolvingDebt (separate / sealed), DebtPayment,
  debt↔expense link.
- **Services/Providers:** CalculationService (installment progress/remaining;
  revolving cycle), debt repository, debt providers.
- **Validations:** Installment: amount/term/installment/first-date valid;
  Revolving: balance/min-due/dates/APR valid; debt-linked expense → exactly one
  payment.
- **Tests:** Unit (installment progress, remaining, revolving update); debt type
  separation tests; integration (debt-linked expense create + idempotent delete
  reversal).
- **Animation/Motion:** Card transitions; subtle progress fill; reduced-motion
  static progress.
- **Manual QA:** Add both types; log payment; update cycle; create+delete linked
  expense; verify reversal; reduced motion.
- **SQA:** Fields never overlap; progress payment-derived; no attribution.
- **Acceptance criteria / Exit criteria:** Installment/revolving fields never
  overlap; installment progress payment-derived; revolving cycle update works;
  debt-linked expense creates exactly one payment; deleting linked expense reverses
  progress correctly; progress animation subtle/useful; tests cover type
  separation; UI never blurs the two types.
- **Risks:** Field bleed between types; non-idempotent reversal.
- **Developer notes:** Model as a sealed type so the compiler blocks mixing.

### Phase 6 — Savings Goals
- **Goal:** Shared household savings goals.
- **Included:** Savings dashboard; emergency fund; goal list; goal detail; add
  goal; add contribution; withdrawals if allowed; goal progress; completion state;
  reduced-motion celebration handling; progress animation; contribution-saved
  feedback; completion animation; reduced-motion fallback for completion.
- **Excluded:** Per-partner contribution comparison (forbidden).
- **Required screens:** Savings Dashboard, Goal List, Goal Detail, Add Goal, Add
  Contribution, (Withdraw if enabled).
- **Components (evaluate):** SavingsGoalCard, EmergencyFundCard, GoalProgressBar,
  ContributionListItem, GoalCompletionState, QuickAmountChip, AppSuccessPulse.
- **Data models:** SavingsGoal, Contribution, Withdrawal (ledger).
- **Services/Providers:** CalculationService (progress = contributions −
  withdrawals, clamped), savings repository, savings providers.
- **Validations:** Target > 0; contribution > 0; withdrawal ≤ current; progress
  clamped 0–100%.
- **Tests:** Unit (progress, contributions, withdrawals, completion, clamping);
  widget (contribution flow, completion, reduced-motion fallback).
- **Animation/Motion:** Progress fill; contribution-saved feedback; completion
  pulse (slow); reduced-motion = calm fade.
- **Manual QA:** Create goal; contribute; withdraw; reach 100%; reduced motion.
- **SQA:** Household-level only; no comparison; derived current amount.
- **Acceptance criteria / Exit criteria:** Savings household-level only; progress
  accurate; completion works; completion rewarding but not excessive;
  reduced-motion replaces celebration with calm fade; no contribution comparison;
  tests cover contributions/withdrawals/completion/reduced-motion.
- **Risks:** Overwriting current amount; excessive celebration.
- **Developer notes:** Current amount is always derived from the ledger.

### Phase 7 — Notifications and Reminders
- **Goal:** Calm household reminders.
- **Included:** One consolidated daily summary; overdue/due-today/upcoming
  reminders; quiet hours; notification preferences; stale revolving-balance nudges;
  payment reminders; savings reminders if applicable; calm notification card
  transitions; badge/status transitions.
- **Excluded:** Noisy per-event spam; blame/panic wording.
- **Required screens:** Notification Center/Summary, Notification Preferences,
  Quiet Hours.
- **Components (evaluate):** ReminderBucket, NotificationSummaryCard,
  NotificationPreferenceRow, QuietHoursPicker.
- **Data models:** ReminderItem, NotificationPreference, QuietHours.
- **Services/Providers:** Scheduling/notification service abstraction, preferences
  provider, reminder grouping logic (in calculation/domain).
- **Validations:** Valid quiet-hours range; preference toggles persist.
- **Tests:** Unit (grouping/bucketing, empty-day skip, quiet-hours suppression);
  preference-effect tests.
- **Animation/Motion:** Calm card/badge transitions (fade); reduced-motion safe.
- **Manual QA:** Trigger each bucket; empty day; quiet hours; toggle prefs;
  permission denied.
- **SQA:** One summary rule; calm copy; no attribution.
- **Acceptance criteria / Exit criteria:** Notifications not noisy; empty days
  skipped; one consolidated summary followed; preferences work; transitions calm
  and readable; tests cover grouping.
- **Risks:** Over-notifying; platform permission edge cases.
- **Developer notes:** Default conservative; the household tunes up, not down.

### Phase 8 — Offline Sync and Data Reliability
- **Goal:** Local-first behavior, sync-pending indicators, conflict rules, recovery.
- **Included:** Local database; offline writes; sync queue; retry/backoff; conflict
  handling; global sync banner; per-record sync status; server-authoritative
  derived fields; no duplicate records on retry; sync banner/chip transitions;
  offline-to-online status animation.
- **Excluded:** Silent optimistic confirmation of server-authoritative values.
- **Required screens:** (Mostly cross-cutting) Sync status surfaces, conflict
  resolution sheet, offline state cards.
- **Components (evaluate):** SyncStatusBanner, RecordSyncChip, OfflineStateCard,
  ConflictResolutionCard, AppStatusTransition.
- **Data models:** Sync queue entry, idempotency key, sync status per record,
  conflict record.
- **Services/Providers:** SyncService (queue, backoff, dedupe), connectivity
  provider, conflict resolver.
- **Validations:** Idempotency key present on writes; bounded retries; queue
  durable across restart.
- **Tests:** Offline write → reconnect → single record; retry/backoff; restart
  persistence; conflict resolution per rule; offline/sync matrix.
- **Animation/Motion:** Sync transitions (noticeable but calm); reduced-motion safe.
- **Manual QA:** Airplane mode flows; reconnect; force conflict; kill/restart app.
- **SQA:** No dup/loss; visible state; documented conflict rules.
- **Acceptance criteria / Exit criteria:** App works offline for supported flows;
  sync indicators visible; conflicts have defined behavior; no silent data loss;
  sync animation noticeable but calm; tests cover offline + retry.
- **Risks:** Duplicate records; data loss; conflict ambiguity.
- **Developer notes:** Idempotency key is mandatory on every sync write.

### Phase 9 — Security, Privacy, and Audit
- **Goal:** Production-grade privacy and security.
- **Included:** Secure authentication; session handling; secure storage;
  app/biometric lock if applicable; data export; data delete request support;
  audit metadata internal only; secure file/receipt handling; privacy policy
  readiness; no-attribution verification; sensitive data protection; calm
  lock/unlock + security feedback motion.
- **Required screens:** Privacy settings, Security settings, App Lock, Export Data,
  Delete Data request.
- **Components (evaluate):** PrivacySettingRow, SecuritySettingCard, AppLockPrompt,
  ExportDataCard.
- **Data models:** Session, secure-storage entries, export bundle, delete request.
- **Services/Providers:** AuthService, secure storage wrapper, AuditService
  (internal), export/delete service.
- **Validations:** Auth/session validity; export completeness; delete completeness
  (incl. images); lock enforcement.
- **Tests:** Secrets not in plain storage/logs; export/delete completeness;
  no-attribution audit; lock behavior.
- **Animation/Motion:** Calm lock/unlock feedback; reduced-motion safe.
- **Manual QA:** Lock/unlock; export; request delete; inspect storage/logs for
  leaks.
- **SQA:** Audit internal only; receipts private; what-leaves-device documented.
- **Acceptance criteria / Exit criteria:** Sensitive actions protected; privacy
  rules documented; receipt images secure; no private/audit metadata leaks to UI;
  security feedback not distracting; security checklist complete.
- **Risks:** Leaky logs; incomplete delete; audit surfacing.
- **Developer notes:** Run a full no-attribution audit here as a dress rehearsal
  for Phase 11.

### Phase 10 — Reports, Dashboard, and Analytics
- **Goal:** Household dashboard summaries and useful reports.
- **Included:** Home dashboard; month summary; KPIs; expense by category; debt
  snapshot; savings snapshot; net cash flow; export data; household health summary;
  monthly household check-in; gentle dashboard card entrance; KPI value
  transitions; reduced-motion-safe dashboard.
- **Excluded:** Any partner-level reporting (forbidden).
- **Required screens:** Home Dashboard, Month Summary, Category Breakdown, Debt
  Snapshot, Savings Snapshot, Monthly Check-in.
- **Components (evaluate):** DashboardKpiCard, HouseholdHealthCard,
  CategoryBreakdownCard, DebtSnapshotCard, SavingsSnapshotCard, MonthlyCheckInCard.
- **Data models:** Derived view models only (no new persisted financial truth);
  immutable monthly snapshots.
- **Services/Providers:** CalculationService (all KPIs), report providers.
- **Validations:** KPI inputs valid; snapshot immutability.
- **Tests:** Unit (KPI + summary calculations); regression tests for dashboard
  KPIs.
- **Animation/Motion:** Gentle card entrance; KPI value transition; reduced-motion
  safe.
- **Manual QA:** Verify each KPI vs underlying data; month switch; reduced motion.
- **SQA:** Household-level only; derived from calc service.
- **Acceptance criteria / Exit criteria:** Dashboard values accurate; derived
  values from calculation service; reports household-level; no partner-level
  reporting; dashboard animation non-distracting; tests cover KPI + summary
  calculations.
- **Risks:** Duplicated calc paths; attribution sneaking into reports.
- **Developer notes:** Reports read only from CalculationService outputs.

### Phase 11 — QA, SQA, and UAT
- **Goal:** Validate the full application before production readiness.
- **Included:** Unit tests; widget tests; integration tests; end-to-end tests;
  accessibility checks; reduced-motion checks; animation performance checks;
  offline sync test matrix; no-attribution audit; calculation correctness; device
  testing; UAT scenarios.
- **Required screens:** N/A (validation phase).
- **Components/Models/Services:** None new; harden + cover existing.
- **Validations:** Full validation regression.
- **Tests:** Full suite green; coverage targets met for calculation/domain.
- **Animation/Motion:** Performance verified (60fps) on emulator + real device;
  reduced-motion verified across flows.
- **Manual QA:** Full manual pass on emulator + real device; accessibility
  checklist.
- **SQA:** No-attribution audit; calculation correctness; offline matrix.
- **Acceptance criteria / Exit criteria:** Critical tests pass; main flows pass on
  emulator + real device; accessibility checklist complete; reduced-motion
  verified; animation performance verified; no P0/P1 defects; UAT signoff ready.
- **Risks:** Late-discovered calc/sync defects; device-specific jank.
- **Developer notes:** This is the consolidated gate before release.

### Phase 12 — Production Readiness and Release
- **Goal:** Prepare for real release.
- **Included:** Build signing; environment configuration; error monitoring;
  performance monitoring; crash reporting; App Store prep; Play Store prep; release
  notes; rollback plan; backup/recovery; privacy policy; terms of use; final
  production checklist; animation performance validation on real devices.
- **Required screens:** N/A (release engineering).
- **Tests:** Release build smoke tests on signed build; monitoring receives events.
- **Animation/Motion:** Final real-device performance validation.
- **Manual QA:** Signed-build smoke test of all critical flows.
- **SQA:** Production readiness checklist (guard 19) all green.
- **Acceptance criteria / Exit criteria:** Production checklist complete; release
  build tested; store requirements ready; rollback plan documented; monitoring
  configured; animation performance acceptable; release approval ready.
- **Risks:** Store rejections; signing/config errors; missing privacy labels.
- **Developer notes:** No animation package ships without prior justification.

### Phase 13 — Theme Selection and Personalization
- **Goal:** Let the household choose a preferred **theme** (named palette) and
  light/dark/system mode, persisted across launches. Post-1.0 enhancement built
  **after** Phase 12 ships; assumes the full app is complete, tested, and
  released.
- **Included:** Theme picker UI (Settings → Appearance); a small catalog of
  designed themes (each a light + dark palette); light/dark/system mode per theme;
  persistence via `shared_preferences` (`ThemePreference { themeId, mode }`);
  startup load + apply; live preview; generalize `themeModeProvider` into a
  theme+mode provider; per-theme contrast/accessibility validation; calm
  theme-switch transition.
- **Excluded:** Arbitrary user-defined custom colors / full theme editor (could be
  a later phase); any change to financial data, calculations, or product copy.
- **Required screens:** Appearance / Theme picker (within Settings); optional
  full-screen theme gallery.
- **Components (evaluate):** ThemeOptionCard (swatch preview), ThemeModeSelector
  (reuse existing), AppliedThemeBadge. Reuse existing design-system primitives;
  **no new token literals** (each theme is `ThemeExtension`s only).
- **Data models:** `ThemePreference` in `shared_preferences` (not Drift —
  see `docs/architecture/data-model-overview.md` §9). No new financial tables.
- **Services/Providers:** `themeProvider` (theme + mode; supersedes
  `themeModeProvider`), preference repository (light prefs), startup loader.
- **Validations:** Unknown/removed `themeId` falls back to the default theme;
  mode always one of light/dark/system; every theme passes contrast checks.
- **Tests:** Unit (persistence round-trip; fallback on unknown theme); widget
  (picker selects + applies; reduced-motion switch); golden (recommended) per
  theme for key components.
- **Animation/Motion:** Theme switch = calm cross-fade (standard token);
  reduced-motion = instant swap. No flashing.
- **Manual QA:** Switch each theme in light/dark/system; relaunch and confirm
  persistence; verify contrast + semantics per theme; reduced motion.
- **SQA:** No partner attribution; calm copy; tokens only (no literals); a11y
  contrast per theme.
- **Acceptance criteria / Exit criteria:** User selects a theme and mode; choice
  persists across restarts; all themes are contrast-safe and reduced-motion safe;
  no regression to any earlier phase; tokens-only (no hardcoded styling); tests
  cover persistence, fallback, and switching.
- **Risks:** Contrast failures in a new palette; literals sneaking in; theme state
  not persisted; switch animation too flashy.
- **Developer notes:** The Phase 0/1 token architecture (`ThemeExtension`-based
  `AppColors`/`AppShadows` + const token classes) was built to make this additive
  — a new theme is a new palette, not new widgets. Light/dark is the first theme.

---

## Cross-Phase Testing Strategy

- Unit tests for all calculation/money/debt/savings/duplicate/validator/grouping
  logic (calculation layer effectively mandatory coverage).
- Widget tests for forms, design-system components, reusable components, and
  reduced-motion behavior.
- Integration tests for every critical flow as it lands (onboarding, money,
  receipts, debt + reversal, savings, sync).
- Accessibility + animation-performance + offline/sync matrices maintained from
  the phase they first apply.
- No-attribution/privacy checks run every phase; full audit in Phase 9 and 11.
- Every fixed bug gets a regression test. (See `.skill/16`.)

---

## Cross-Phase Documentation Requirements

- `docs/architecture/` — decisions (state mgmt, nav, DB, rounding, snapshots,
  audit, conflict rules), capability matrix, API contracts index.
- `docs/ui-ux/` — design tokens, motion tokens, component catalog, screen maps.
- `docs/api-contracts/` — endpoint contracts (when backend lands).
- `docs/qa/` — manual QA + SQA checklists, UAT scenarios, test matrices.
- `docs/development-phases/` — this plan + per-phase completion records.
- Update docs **within** the phase; a phase isn't done if docs lag.

---

## Definition of Ready

A task/phase is Ready when:
- Goal + scope + included/excluded defined.
- Source-of-truth checked; no unresolved conflict (or conflict surfaced).
- Required screens/components/models/services/validations identified.
- Test plan + animation/reduced-motion expectations identified.
- File ownership check done for new files.
- Within the current approved phase.

## Definition of Done

A task/phase is Done when:
- Scope, screens, components, validations complete.
- Required animations + reduced-motion implemented where applicable.
- Required unit/widget/integration tests passing.
- Manual QA + SQA checklists complete; no P0/P1 defects.
- Docs updated; code reviewed; no duplication; reuse strategy followed.
- Design-system + animation consistency confirmed.
- Product rules confirmed; no partner-attribution violation.

---

## Phase Completion Checklist

```txt
[ ] Feature scope completed
[ ] Required screens completed
[ ] Required widgets/components completed
[ ] Required validations completed
[ ] Required animations implemented where applicable
[ ] Required reduced-motion behavior implemented where applicable
[ ] Required unit tests passing
[ ] Required widget tests passing
[ ] Required integration tests passing where applicable
[ ] Manual QA checklist completed
[ ] No known P0/P1 defects
[ ] Documentation updated
[ ] Code reviewed
[ ] No duplicate functionality introduced
[ ] Reusable component strategy followed
[ ] Design system consistency confirmed
[ ] Animation consistency confirmed
[ ] Product rules confirmed
[ ] No partner-attribution violation
[ ] Phase marked complete
```

---

## Risk Register

| ID | Risk | Phase(s) | Impact | Mitigation |
|----|------|----------|--------|------------|
| R1 | Partner-attribution creep in UI/copy | All | P0 identity breach | Guard 02; grep banned strings; audit Phases 9 & 11 |
| R2 | Floating-point money / duplicated calc | 3,5,6,10 | Wrong money | Guard 11; minor units; single calc service + unit tests |
| R3 | Installment/revolving field bleed | 5 | Wrong debt logic | Sealed types; separation tests |
| R4 | Receipt auto-save / who-paid / image leak | 4 | Trust + privacy | Guard 10/14; review-first; on-device OCR; private storage |
| R5 | Sync duplicates / data loss | 8 | Data integrity | Idempotency keys; durable queue; dedupe tests |
| R6 | Over-animation / reduced-motion ignored | All UI | A11y + calm breach | Guard 23; reduced-motion tests; perf checks |
| R7 | Premature/duplicate components | All | Maintainability | Guards 18/22; ownership check; rule of three |
| R8 | Scope creep across phases | All | Schedule + quality | Guard 20 phase gate |
| R9 | Unjustified heavy/animation packages | All | Perf + risk | Guards 05/19/23; written justification required |
| R10 | Secrets/PII in logs or storage | 9,12 | Security | Guard 14; secure storage; log scrubbing |
| R11 | New theme palette fails contrast / a11y | 13 | A11y breach | Per-theme contrast checks; tokens-only; golden tests; reduced-motion switch |

---

## Recommended Next Step

Complete and approve **Phase 0** using the Phase 0 Starting Checklist (in the
project README/answer): confirm stack decisions, author design + motion token
docs, lock the reusable-component and animation strategies, set up linting +
testing baseline, then get explicit approval before any Phase 1 code.

# .skill/22-reusable-component-and-widget-guard.md

## Purpose

Maximize consistency and maintainability through reusable components — **without
premature abstraction.** Reuse what exists; extract only when justified.

## When to use

- Before creating/changing any widget or component.
- When a UI/animation pattern repeats.

## Reuse rule (decision threshold)

- Pattern appears **once** → implement locally in the feature.
- Pattern appears **twice** → consider extracting.
- Pattern appears **three+ times** → create a reusable component.
- **Design-system-level** component → reusable from the start.
- If it controls **money, status, navigation, form input, validation, privacy
  behavior, or animation behavior** → prefer reusable + centralized from the
  start.
- If reuse would make code harder to understand → avoid premature abstraction.

## Rules to enforce

1. **Reuse existing widgets before creating new ones** (run the guard-18 ownership
   check first).
2. **Feature vs shared placement:** feature-specific components live in the
   feature; promote to `shared/` only when used by 2+ features.
3. Reusable components have **clear, typed props/parameters**; no hidden global
   state.
4. Reusable components must **not contain unrelated business logic** (presentation
   only; money/status via centralized helpers).
5. Money/status/privacy/animation components use centralized helpers and product
   rules (guards 02/07/11/23).
6. Avoid duplicate components with the same responsibility (guard 17/18).

## Required reusable component candidates (evaluate, don't force)

App shell, BottomNav, CenterAddButton, AppButton (primary/secondary/text),
AppCard, SectionCard, KpiCard, MoneyText, StatusBadge, TypeBadge, CategoryPill,
AppInput, CurrencyInput, DatePickerField, SelectField, EmptyState, LoadingState,
ErrorState, SyncStatusBanner, AppBottomSheet, AddActionOption, ListItemRow,
ExpenseListItem, IncomeListItem, DebtCard (Installment/Revolving), SavingsGoalCard,
ReceiptScanFrame, ReceiptPreviewCard, DetectedExpenseCard, DuplicateWarningCard.

## Reusable animation candidates (evaluate, don't force)

AppFadeIn, AppSlideFadeIn, AppAnimatedSwitcher, AppPressedScale,
AppBottomSheetTransition, AppStatusTransition, AppSuccessPulse, ReceiptScannerLine,
ChecklistStepAnimation, ReducedMotionWrapper. (See guard 23.)

## Reusable component guard rule (ask before creating)

- Does an existing widget already solve this?
- Is there a shared component to extend?
- Is this pattern repeated across multiple screens?
- Is this a design-system-level component?
- Is the abstraction worth it / will it reduce duplication?
- Will it preserve design consistency and ease testing?

If the answers don't justify it, **don't create a generic reusable component.**

## Files or areas usually affected

- `shared/widgets/`, `shared/components/`, `shared/animations/`
- `features/**/presentation/widgets/`

## Common mistakes to prevent

- Premature/over-general components.
- Duplicate components with the same job.
- Reusable widget holding business/money logic.
- Promoting to shared on first use.
- Skipping the ownership check.

## Required review checklist

- [ ] Ownership check run; existing component reused/extended where possible.
- [ ] Reuse threshold satisfied (3×, or design-system/critical category).
- [ ] Correct feature vs shared placement.
- [ ] Typed props; no unrelated business logic.
- [ ] Money/status/privacy/animation via centralized helpers.
- [ ] No duplicate responsibility.

## Required output format

Guard-18 ownership check first, then router implementation/review format.

## Testing expectations

- Widget tests for shared/reusable components (render, variants, states).
- Reduced-motion behavior tests for reusable animation helpers (guard 23).

## Phase-gate impact

A phase fails if duplicate/premature components were introduced or
design-system/critical components were not centralized.

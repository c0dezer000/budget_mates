# Folder Structure — Feature-First (Phase 0)

> Records the approved layout (guard 05 ADR-008). Single ownership per
> functionality (guard 18); promote feature-local code to `shared/` only when used
> by 2+ features (guard 22). No feature code is created in Phase 0 — this is the
> map Phase 1+ fills in.

## Top level

```txt
lib/
  main.dart                 # entrypoint only — no business logic (guard 05)
  app/                      # app wiring: theme, router, motion, root widget
    theme/                  # AppColors/AppSpacing/AppRadii/AppShadows/AppTypography ThemeExtensions
    motion/                 # AppMotion tokens + ReducedMotionWrapper (Phase 1)
    router/                 # go_router config, route names, shell
    app.dart                # root MaterialApp.router + ProviderScope
  core/                     # cross-cutting, non-feature
    money/                  # Money value object + single formatter (guard 07/11)
    result/                 # error/result types
    logging/                # logger abstraction (no print)
    extensions/             # token-only context/widget utilities (guard 21)
    constants/
  shared/                   # reusable, used by 2+ features (guard 22)
    widgets/                # AppButton, AppCard, AppInput, AppBottomSheet ...
    status/                 # StatusBadge/TypeBadge (icon + label + color)
    animations/             # AppPressedScale, AppSuccessPulse, AppAnimatedSwitcher
    formatters/             # presentation formatters that wrap core/money
    states/                 # Empty/Loading/Error/Offline state widgets
  features/
    <feature>/
      data/                 # models, DTOs, mappers, repositories (impl), sources
      domain/               # entities, value objects, use cases, repo interfaces
      presentation/         # screens, widgets, controllers/providers, state
  services/                 # app-level service boundaries (see below)

test/
  unit/                     # calculation, money, validators, grouping (guard 16)
  widget/                   # forms, design-system + reusable components, reduced-motion
  integration/              # critical flows (onboarding, money, receipts, debt, sync)
```

## Planned features (filled per phase, not now)

`household_onboarding` (P2) · `money` (P3) · `receipts` (P4) · `debt` (P5) ·
`savings` (P6) · `notifications` (P7) · `sync` (P8) · `security` (P9) ·
`dashboard` (P10).

## Service boundaries (defined now, implemented in their phase)

| Service | Owns | Phase |
|---|---|---|
| `CalculationService` | all derived money values (single math owner) | P3 |
| `ReceiptParsingService` | OCR/parsing behind an interface | P4 |
| `SyncService` | queue, backoff, dedupe, idempotency | P8 |
| `AuditService` | internal audit metadata (never surfaced as UI) | P9 |
| `AuthService` | auth/session/lock | P9 |
| notification/scheduling service | consolidated reminders | P7 |

## Rules

- Presentation never imports `data/` sources directly — go through `domain`/repos.
- Money math lives in `core/money` + `CalculationService`, never in widgets.
- A piece of functionality has exactly one owning file (one formatter, one status
  mapper, one bottom-sheet wrapper). No `*_new`, `*2`, `final_*` duplicates.
- Package imports only (`always_use_package_imports`).

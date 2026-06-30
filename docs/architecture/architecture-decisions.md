# Architecture Decisions — Household Finance App

> Source-of-truth item #6 (architecture decisions). Records the decisions fixed in
> Phase 0 so later phases implement, not re-litigate. Stack is mandated by
> `.skill/05`; this file is the durable record of it. Money/data conventions
> coordinate with `.skill/11`; styling with `.skill/21`.

## Status

Phase 0 — In progress. These decisions are proposed-and-recorded; they become
**Approved** at the Phase 0 gate.

---

## ADR-001 — State management: Riverpod

- **Decision:** `flutter_riverpod`, single approach app-wide. No second state
  framework, no ad-hoc `setState` for shared/business state.
- **Why:** testable, compile-safe, good for derived/async state; DI via providers
  (no separate DI framework).
- **Consequence:** providers/repositories must be testable — no hidden
  singletons/statics (guard 05).

## ADR-002 — Navigation: go_router

- **Decision:** `go_router` for declarative routes, deep links, typed navigation.
- **Why:** matches guard 05/06; supports the shell + bottom-nav + center-Add IA.

## ADR-003 — Local persistence: Drift + secure storage + prefs

- **Decision:** Drift (SQLite) for relational, transactional financial data;
  `flutter_secure_storage` for secrets/tokens; `shared_preferences` for light,
  non-sensitive prefs only.
- **Why:** financial data is relational and needs transactions/migrations
  (guard 11/12); secrets must never live in plain prefs (guard 14).

## ADR-004 — Immutability: Freezed + sealed classes

- **Decision:** models are immutable via `freezed`; debt types and other unions
  modeled as **sealed** types so the compiler blocks mixing (guard 08).
- **Why:** correctness; `copyWith`; exhaustive `switch` over states.

## ADR-005 — Money: integer minor units + Money value object

- **Decision:** money is stored and computed as **integer minor units** (e.g.
  cents), never floating point. A single `Money` value object wraps the integer;
  a single formatter (built on `intl`) owns display; tabular figures everywhere.
- **Why:** Money Accuracy Rule (guard 07/11); avoids float drift; one calculation
  layer owns all derived values.
- **Consequence:** no `double` arithmetic on money in widgets or anywhere else;
  rounding rules documented and unit-tested in Phase 3 when `CalculationService`
  lands.

## ADR-006 — Single calculation layer

- **Decision:** all derived financial values (net income, totals, debt progress,
  savings progress, KPIs) come from one `CalculationService`/domain layer. Widgets
  never compute money.
- **Why:** guard 11; prevents duplicated/diverging math (Risk R2).

## ADR-007 — Styling: token-backed ThemeExtension (no Tailwind package)

- **Decision:** centralized `ThemeExtension`-based tokens (`AppColors`,
  `AppSpacing`, `AppRadii`, `AppShadows`, `AppTypography`, `AppMotion`) plus a
  small in-house utility layer that accepts **token values only**. No third-party
  "Tailwind for Flutter" package.
- **Why:** guard 21 — keeps utility-first speed while the design system stays the
  single source of truth; theme-aware (light **and** dark, both designed).
- **Reference:** token values in `docs/ui-ux/design-tokens.md` (this phase).

## ADR-008 — Architecture: feature-first layering

- **Decision:** feature-first structure with `data` / `domain` / `presentation`
  per feature; shared primitives in `lib/shared`; cross-cutting in `lib/core`;
  app wiring in `lib/app`. Presentation never touches data sources directly.
- **Why:** guard 05; testability and single ownership (guard 18).
- **Reference:** `docs/architecture/folder-structure.md`.

## ADR-009 — API strategy: contract-first, local-first

- **Decision:** the app is **local-first**; the backend (when it lands) is
  contract-first with idempotency keys on every sync write (guard 12/15). Server
  is authoritative for server-derived fields; no silent optimistic confirmation of
  those.
- **Why:** offline reliability without duplicates/loss (Risk R5).
- **Consequence:** API contracts documented under `docs/api-contracts/` when the
  backend phase begins (Phase 8+).

## ADR-010 — Receipt OCR behind a service interface

- **Decision:** receipt parsing sits behind a `ReceiptParsingService` interface;
  candidate impl is on-device ML Kit text recognition, **confirmed in Phase 4**.
  Review-first always; never auto-save; never asks who paid (guard 10).
- **Why:** swap the OCR engine without UI rework; privacy (Risk R4).

## ADR-011 — Logging: abstraction, never `print`

- **Decision:** a logger abstraction is used in production code; `avoid_print` is
  an analyzer **error** (see `analysis_options.yaml`).
- **Why:** guard 05; avoids leaking PII to stdout (guard 14, Risk R10).

## ADR-012 — Local database: Drift (SQLite), schema documented separately

- **Decision:** the on-device store is **Drift (SQLite)** (confirms ADR-003). The
  **planned database structure** — conventions, entity catalog, ER relationships,
  shared sync/audit columns, and migration strategy — lives in
  `docs/architecture/data-model-overview.md` and is realized **per feature phase**
  (first tables in Phase 2). No tables are implemented in Phase 0/1.
- **Why:** financial data is relational/transactional with explicit FKs and
  migrations; Drift gives type-safe, reactive, testable SQLite (vs Isar/Hive/
  ObjectBox/sqflite — see the data-model doc for the comparison). Backend DB stays
  contract-first/deferred (ADR-009).

## ADR-013 — Theme selection persisted in `shared_preferences` (Phase 13)

- **Decision:** user-selectable themes are a personalization preference stored in
  `shared_preferences` as `ThemePreference { themeId, mode }` — **not** in Drift.
  Implemented in **Phase 13 — Theme Selection & Personalization** (post-1.0).
- **Why:** it is light, non-sensitive UI state (ADR-003 prefs tier). The
  `ThemeExtension` token architecture (ADR-007) already makes adding themes
  additive; today's light/dark is the first theme. See the phase plan (Phase 13)
  and `data-model-overview.md` §9.

---

## Deferred decisions (recorded, decided in their phase)

| Topic | Decided in | Notes |
|---|---|---|
| OCR engine confirmation | Phase 4 | on-device ML Kit candidate |
| Conflict-resolution rules (per entity) | Phase 8 | documented before sync ships |
| Notification scheduling backend | Phase 7 | one consolidated daily summary |
| Auth/session mechanism | Phase 9 | secure storage + optional biometric lock |
| Animation package need (Lottie/Rive) | Per phase | only with written justification (guard 23) |

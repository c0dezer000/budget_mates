# Data Model & Database Structure — Planned (living)

> **Planned database structure** for the household-first finance app. This is the
> single owner of the schema plan; it is **binding convention**, realized
> **per feature phase** (no tables are implemented in Phase 0/1). Sourced from the
> phase plan (per-phase *Data models*), the exported design reference, and guards
> **11** (data model & calculation) and **12** (offline sync & local-first).
> Decisions here align with `architecture-decisions.md` (ADR-003/005/009/012/013).
>
> Rule of thumb: **money is integer minor units; derived values are never stored
> as source of truth; audit metadata is internal-only; sync/idempotency columns
> exist on syncable tables from the first migration.**
>
> **Detailed per-table columns + descriptions:** see the data dictionary in
> [`database-schema.md`](database-schema.md). This file is the high-level map;
> that file is the column-level spec.

---

## 1. Database decision

| Concern | Choice | Why |
|---|---|---|
| **On-device relational store (primary)** | **Drift (SQLite)** | Financial data is relational + transactional (FKs like expense↔payment), needs migrations, type-safe queries, and reactive streams that pair well with Riverpod. Confirmed as ADR-003. |
| Secrets / tokens | `flutter_secure_storage` | Never store secrets in SQLite/prefs (guard 14). |
| Light, non-sensitive prefs (incl. **theme selection**) | `shared_preferences` | Tiny key/values; no schema/migrations needed. Theme choice lives here (see §9, Phase 13). |
| Backend database | **Deferred / contract-first** | Local-first first (ADR-009). Server is authoritative for server-derived fields when it lands; a relational DB (e.g. Postgres-class) is the likely target but is **not decided now** — chosen in the backend phase. |

### Alternatives considered (and why not, for the local store)
- **Isar / ObjectBox / Hive** — fast NoSQL/object stores, but weaker for relational
  integrity, explicit FKs, and SQL migrations that financial data needs.
- **sqflite / floor** — raw/thin SQLite; Drift gives the same SQLite engine with
  type-safe queries, codegen, reactive watches, and a first-class migration API.
- **Decision:** **Drift (SQLite)** for the local store. No conflict with the
  approved stack (guard 01).

---

## 2. Modeling conventions (guard 11)

- **Money:** stored as **integer minor units** (e.g. cents) in `INTEGER` columns,
  plus an ISO-4217 `currencyCode`. A single `Money` value object wraps them; one
  formatter owns display (tabular figures). **No floating point for money, ever.**
- **Rounding:** integer add/subtract never rounds. Division/allocation rounds with
  one documented strategy (proposed: round-half-away-from-zero at the boundary).
  Finalized + unit-tested when `CalculationService` lands (Phase 3).
- **Immutability:** domain models immutable (`freezed`) with `copyWith`; DTOs map
  to/from Drift rows. Debt types are **sealed** so installment/revolving never mix.
- **IDs:** client-generated, stable, collision-resistant **ULID** strings (`TEXT`
  PKs). ULIDs are time-sortable and let the device mint IDs offline, which also
  anchors idempotency (guard 12).
- **Foreign keys:** explicit and enforced (`expense.debtPaymentId`,
  `contribution.goalId`, `member.householdId`, …).
- **Soft delete / archive:** user-facing "delete" is a soft delete (`deletedAt`)
  where reversal/audit matters; hard delete only for privacy erasure (Phase 9).
- **Derived values are NOT persisted as truth:** savings current amount, debt
  progress, net income, KPIs are computed by the calculation layer. The **only**
  stored-derived exception is **immutable monthly snapshots** (closed months) —
  documented policy, finalized in Phase 10.
- **Audit metadata is internal-only:** `createdBy/updatedBy` exist for integrity
  but are **never surfaced as blame UI** (guards 02/14).

---

## 3. Shared columns (every syncable table, from migration v1)

So we never retrofit sync later (guard 12), syncable tables carry these from the
first migration:

| Column | Type | Purpose |
|---|---|---|
| `id` | TEXT (ULID) | stable primary key, client-generated |
| `createdAt` / `updatedAt` | INTEGER (epoch ms) | timestamps |
| `createdBy` / `updatedBy` | TEXT (memberId) | **audit-internal only** |
| `idempotencyKey` | TEXT | dedupe on retry; no duplicate records (guard 12) |
| `syncStatus` | TEXT enum | `savedOnDevice` · `syncing` · `synced` · `syncIssue` |
| `deletedAt` | INTEGER? | soft-delete tombstone (nullable) |

`syncStatus` maps 1:1 to the `RecordSyncChip` labels ("Saved on this device",
"Syncing", "Synced", "Sync issue").

---

## 4. Entity catalog (by the phase it lands)

| Entity | Phase | Key fields | Relationships |
|---|---|---|---|
| Household | 2 | name, currencyCode | 1—* Member, Invite, and all financial records |
| Member | 2 | displayName, roleId | *—1 Household, *—1 Role |
| Role | 2 | name, capabilities | 1—* Member |
| Invite | 2 | code, status, expiresAt | *—1 Household |
| Category | 3 | name, kind (income/expense), icon | 1—* Income/Expense |
| Income | 3 | amountMinor, currencyCode, date, categoryId | *—1 Household, *—1 Category |
| Expense | 3 | amountMinor, currencyCode, date, status, categoryId, `debtPaymentId?`, `receiptId?` | *—1 Household/Category; 0..1—1 DebtPayment; 0..1 Receipt |
| Receipt | 4 | imageRef (secure), merchant, total, duplicateKey | 1—0..1 Expense |
| InstallmentDebt | 5 | principalMinor, termCount, installmentMinor, firstDueDate | *—1 Household; 1—* DebtPayment |
| RevolvingDebt | 5 | balanceMinor, minDueMinor, apr, cycleDates | *—1 Household (**never shares installment fields**) |
| DebtPayment | 5 | amountMinor, date, installmentDebtId, `expenseId?` | *—1 InstallmentDebt; 0..1—1 Expense (exactly-once) |
| SavingsGoal | 6 | name, targetMinor, currencyCode | *—1 Household; 1—* Contribution/Withdrawal |
| Contribution | 6 | amountMinor, date, goalId | *—1 SavingsGoal |
| Withdrawal | 6 | amountMinor, date, goalId | *—1 SavingsGoal |
| ReminderItem | 7 | type, dueDate, payloadRef | *—1 Household |
| NotificationPreference / QuietHours | 7 | toggles, range | per-household settings |
| SyncQueueEntry / ConflictRecord | 8 | op, payload, idempotencyKey, attempts | cross-cutting sync infra |
| Session / ExportBundle / DeleteRequest | 9 | (secure storage where sensitive) | security/privacy |
| MonthlySnapshot | 10 | month, immutable KPI rollups | derived, frozen |
| ThemePreference | 13 | themeId, mode | **shared_preferences, not Drift** (see §9) |

---

## 5. Relationship sketch (ER, text)

```txt
Household
 ├─1—*─ Member ──*—1── Role
 ├─1—*─ Invite
 ├─1—*─ Category ──1—*── Income
 │                └─1—*── Expense ──0..1—1── DebtPayment   (debt-linked = exactly one)
 │                          └─0..1── Receipt
 ├─1—*─ InstallmentDebt ──1—*── DebtPayment
 ├─1—*─ RevolvingDebt        (separate type; cycle updates only)
 ├─1—*─ SavingsGoal ──1—*── Contribution
 │                   └─1—*── Withdrawal
 ├─1—*─ ReminderItem
 └─1—*─ MonthlySnapshot       (immutable; closed months)
```

**Critical integrity rules baked into the shape:**
- **Installment ≠ Revolving:** separate tables / sealed types; fields never bleed
  (guard 08).
- **Debt-linked expense ↔ exactly one DebtPayment;** deleting the expense reverses
  the payment **exactly once** (idempotent) (guard 11).
- **Savings current amount = Σcontributions − Σwithdrawals (clamped),** derived —
  never stored mutably.

---

## 6. Migration strategy (Drift)

- `schemaVersion` starts at **1** including the shared sync/audit columns so they
  never need backfilling.
- Each phase adds tables/columns via **additive** migrations
  (`MigrationStrategy.onUpgrade`, stepwise); destructive changes avoided.
- Every migration gets a test (guard 16); Drift schema snapshots are versioned.
- FKs enabled (`PRAGMA foreign_keys = ON`).

---

## 7. Calculation boundary (guard 11)

No table stores a value that the calculation layer can derive. `CalculationService`
(Phase 3+) is the single math owner for net income, totals, debt progress, savings
progress, and dashboard KPIs. Snapshots (Phase 10) are the one immutable, stored
exception and are write-once.

---

## 8. Conflict & sync (guard 12) — decided in Phase 8

- Every write carries `idempotencyKey`; local + server dedupe on it.
- Per-entity conflict rules documented when sync lands (default: last-write-wins
  with audit; field-merge where safe). `ConflictRecord` captures unresolved cases.
- Durable queue survives restart; bounded backoff; no silent data loss.

---

## 9. Theme selection persistence (Phase 13)

User-selectable themes are a **personalization preference**, not financial data:

- Stored in **`shared_preferences`** as `ThemePreference { themeId, mode }` —
  `themeId` selects a named palette, `mode` is light/dark/system.
- The token architecture already supports this: each theme is a set of
  `ThemeExtension`s (`AppColors`, …); adding a theme = adding a palette, no widget
  changes (guards 04/21). Today's light/dark is the first such theme.
- Loaded at startup; the `themeModeProvider` generalizes into a theme+mode
  provider in Phase 13. Contrast/accessibility validated per theme.
- See the phase plan: **Phase 13 — Theme Selection & Personalization**.

---

## 10. Open decisions (TBD, by phase)

- Backend database engine + contracts — backend phase (not now).
- Final rounding strategy + edge cases — Phase 3 (with `CalculationService`).
- Per-entity conflict-resolution rules — Phase 8.
- Monthly snapshot exact rollup fields — Phase 10.
- Catalog of shipped themes for Phase 13 — Phase 13 (design-led).

# Database Schema — Detailed Tables & Columns (planned)

> Detailed **data dictionary** for the local Drift (SQLite) store. Companion to
> `data-model-overview.md` (which holds the decision, conventions, ER sketch, and
> per-phase catalog). **Planned / binding convention — realized per feature
> phase**; no tables exist in Phase 0/1. Guards 11 (modeling) and 12 (sync).
>
> Conventions recap: money = `INTEGER` **minor units** + `currency_code`; PKs are
> **ULID** `TEXT`; business dates are `TEXT` ISO `YYYY-MM-DD`; system timestamps
> are `INTEGER` epoch-ms; booleans are `INTEGER` `0/1`; enums are `TEXT` with the
> allowed values listed. Derived values (progress, totals, KPIs) are **not
> stored** (computed by `CalculationService`); monthly snapshots are the one
> write-once exception.

---

## Standard columns (on every syncable table)

To avoid retrofitting sync later, every household-data table includes these from
migration **v1**. Per-table sections below list only **table-specific** columns
and note `Standard columns: yes`.

| Column | Type | Null | Description |
|---|---|---|---|
| `id` | TEXT | no (PK) | ULID, client-generated, stable |
| `created_at` | INTEGER | no | epoch-ms created |
| `updated_at` | INTEGER | no | epoch-ms last update |
| `created_by` | TEXT | yes | member id — **audit-internal only**, never shown |
| `updated_by` | TEXT | yes | member id — **audit-internal only**, never shown |
| `idempotency_key` | TEXT | no | dedupe key for sync retries (guard 12) |
| `sync_status` | TEXT | no | `savedOnDevice` \| `syncing` \| `synced` \| `syncIssue` |
| `deleted_at` | INTEGER | yes | soft-delete tombstone (null = active) |

Infra tables (`sync_queue_entries`, `conflict_records`) define their own columns
and do **not** carry the standard set (noted inline).

---

## Enumerations

| Enum | Values |
|---|---|
| `sync_status` | savedOnDevice, syncing, synced, syncIssue |
| `category.kind` | income, expense |
| `expense.status` | paid, pending, overdue |
| `invite.status` | pending, accepted, expired, revoked |
| `receipt.status` | analyzing, reviewed, saved, notAnExpense |
| `reminder.type` | paymentDue, overdue, staleBalance, savings, summary |
| `reminder.bucket` | overdue, dueToday, upcoming |
| `syncQueue.operation` | insert, update, delete |
| `syncQueue.status` | queued, inFlight, failed, done |
| `conflict.resolution` | pending, localWins, serverWins, merged |
| `theme.mode` | system, light, dark |

---

# Phase 2 — Household & Onboarding

## `households`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `name` | TEXT | no | | Household display name |
| `currency_code` | TEXT | no | | ISO-4217 default currency |
| Standard columns | | | | yes |

## `roles`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `name` | TEXT | no | | Role name (e.g. owner, member) |
| `capabilities` | TEXT | no | | JSON array of capability flags (guard 03) |
| Standard columns | | | | yes |

## `members`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `role_id` | TEXT | no | FK→roles.id | Member's role |
| `display_name` | TEXT | no | | Member display name |
| `joined_at` | INTEGER | yes | | epoch-ms joined |
| Standard columns | | | | yes |

## `invites`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Household being joined |
| `code` | TEXT | no | unique | Invite token / link code |
| `status` | TEXT | no | | `invite.status` enum |
| `expires_at` | INTEGER | yes | | epoch-ms expiry |
| Standard columns | | | | yes |

---

# Phase 3 — Money: Income & Expenses

## `categories`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `name` | TEXT | no | | Category name |
| `kind` | TEXT | no | | `category.kind` (income/expense) |
| `icon` | TEXT | yes | | Material Symbols icon name |
| Standard columns | | | | yes |

## `incomes`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `category_id` | TEXT | yes | FK→categories.id | Income category |
| `amount_minor` | INTEGER | no | | Gross amount, minor units |
| `deductions_minor` | INTEGER | yes | | Deductions, minor units (net = amount − deductions; validate ≤ amount) |
| `currency_code` | TEXT | no | | ISO-4217 |
| `date` | TEXT | no | | `YYYY-MM-DD` |
| `note` | TEXT | yes | | Optional note |
| Standard columns | | | | yes |

## `expenses`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `category_id` | TEXT | yes | FK→categories.id | Expense category |
| `amount_minor` | INTEGER | no | | Amount, minor units |
| `currency_code` | TEXT | no | | ISO-4217 |
| `date` | TEXT | no | | `YYYY-MM-DD` |
| `status` | TEXT | no | | `expense.status` (paid/pending/overdue) |
| `debt_payment_id` | TEXT | yes | FK→debt_payments.id | Debt-linked expense → **exactly one** payment |
| `receipt_id` | TEXT | yes | FK→receipts.id | Source receipt, if scanned |
| `note` | TEXT | yes | | Optional note |
| Standard columns | | | | yes |

---

# Phase 4 — Receipt Scanning

## `receipts`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `image_ref` | TEXT | no | | Reference into **secure** image storage (never the bytes) |
| `merchant` | TEXT | yes | | Detected merchant |
| `total_minor` | INTEGER | yes | | Detected total, minor units |
| `currency_code` | TEXT | yes | | ISO-4217 |
| `duplicate_key` | TEXT | yes | | Hash(merchant+amount+date) for duplicate detection |
| `status` | TEXT | no | | `receipt.status` (analyzing/reviewed/saved/notAnExpense) |
| Standard columns | | | | yes |

> Receipt **review-first**: never auto-saved; never records "who paid" (guard 10).

---

# Phase 5 — Debt (Installment & Revolving, kept separate)

## `installment_debts`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `name` | TEXT | no | | Debt name |
| `principal_minor` | INTEGER | no | | Original principal, minor units |
| `currency_code` | TEXT | no | | ISO-4217 |
| `term_count` | INTEGER | no | | Number of installments |
| `installment_minor` | INTEGER | no | | Amount per installment, minor units |
| `first_due_date` | TEXT | no | | `YYYY-MM-DD` |
| `apr` | REAL | yes | | Annual rate (a ratio, not money) |
| Standard columns | | | | yes |

> Progress ("X of N", remaining) is **payment-derived**, never stored.

## `revolving_debts`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `name` | TEXT | no | | Debt name |
| `balance_minor` | INTEGER | no | | Current statement balance, minor units (manually updated) |
| `currency_code` | TEXT | no | | ISO-4217 |
| `min_due_minor` | INTEGER | yes | | Minimum due, minor units |
| `apr` | REAL | yes | | Annual rate |
| `cycle_start_date` | TEXT | yes | | `YYYY-MM-DD` |
| `cycle_due_date` | TEXT | yes | | `YYYY-MM-DD` |
| Standard columns | | | | yes |

> **No installment fields here** (no `term_count`/`installment_minor`): the two
> debt types never share columns (guard 08).

## `debt_payments`  (installment payments)
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `installment_debt_id` | TEXT | no | FK→installment_debts.id | Parent debt |
| `expense_id` | TEXT | yes | FK→expenses.id | Linked expense (0..1) — **exactly-once**, idempotent reversal |
| `amount_minor` | INTEGER | no | | Payment amount, minor units |
| `currency_code` | TEXT | no | | ISO-4217 |
| `date` | TEXT | no | | `YYYY-MM-DD` |
| Standard columns | | | | yes |

> Revolving balance changes are recorded by updating `revolving_debts.balance_minor`
> (with audit columns). A `revolving_balance_history` ledger may be added in
> Phase 5 if an audit trail of cycle updates is required.

---

# Phase 6 — Savings Goals

## `savings_goals`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `name` | TEXT | no | | Goal name |
| `target_minor` | INTEGER | no | | Target amount, minor units |
| `currency_code` | TEXT | no | | ISO-4217 |
| `is_emergency_fund` | INTEGER | no | | 0/1 emergency-fund flag |
| Standard columns | | | | yes |

> Current amount = Σ`contributions` − Σ`withdrawals` (clamped 0..target). Derived,
> never stored.

## `contributions`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `goal_id` | TEXT | no | FK→savings_goals.id | Parent goal |
| `amount_minor` | INTEGER | no | | Contribution, minor units |
| `currency_code` | TEXT | no | | ISO-4217 |
| `date` | TEXT | no | | `YYYY-MM-DD` |
| Standard columns | | | | yes |

## `withdrawals`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `goal_id` | TEXT | no | FK→savings_goals.id | Parent goal |
| `amount_minor` | INTEGER | no | | Withdrawal, minor units (≤ current) |
| `currency_code` | TEXT | no | | ISO-4217 |
| `date` | TEXT | no | | `YYYY-MM-DD` |
| Standard columns | | | | yes |

---

# Phase 7 — Notifications & Reminders

## `reminder_items`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `type` | TEXT | no | | `reminder.type` |
| `bucket` | TEXT | yes | | `reminder.bucket` (overdue/dueToday/upcoming) |
| `due_date` | TEXT | yes | | `YYYY-MM-DD` |
| `payload_ref` | TEXT | yes | | Source record id (expense/debt/goal) |
| Standard columns | | | | yes |

## `notification_preferences`  (one row per household)
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `daily_summary_enabled` | INTEGER | no | | 0/1 — one consolidated summary |
| `payment_reminders_enabled` | INTEGER | no | | 0/1 |
| `savings_reminders_enabled` | INTEGER | no | | 0/1 |
| `stale_balance_nudges_enabled` | INTEGER | no | | 0/1 |
| Standard columns | | | | yes |

## `quiet_hours`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `enabled` | INTEGER | no | | 0/1 |
| `start_minute` | INTEGER | no | | Minutes from midnight (0–1439) |
| `end_minute` | INTEGER | no | | Minutes from midnight (0–1439) |
| Standard columns | | | | yes |

---

# Phase 8 — Offline Sync (infra; own columns, no standard set)

## `sync_queue_entries`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `id` | TEXT | no | PK | ULID |
| `entity_table` | TEXT | no | | Target table name |
| `entity_id` | TEXT | no | | Target row id |
| `operation` | TEXT | no | | `syncQueue.operation` |
| `payload` | TEXT | no | | Serialized change set |
| `idempotency_key` | TEXT | no | unique | Dedupe key |
| `attempts` | INTEGER | no | | Retry count (default 0) |
| `next_attempt_at` | INTEGER | yes | | epoch-ms (backoff schedule) |
| `status` | TEXT | no | | `syncQueue.status` |
| `created_at` | INTEGER | no | | epoch-ms |

## `conflict_records`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `id` | TEXT | no | PK | ULID |
| `entity_table` | TEXT | no | | Conflicting table |
| `entity_id` | TEXT | no | | Conflicting row id |
| `local_payload` | TEXT | no | | Local version |
| `server_payload` | TEXT | no | | Server version |
| `resolution` | TEXT | no | | `conflict.resolution` |
| `created_at` | INTEGER | no | | epoch-ms |
| `resolved_at` | INTEGER | yes | | epoch-ms when resolved |

---

# Phase 9 — Security, Privacy & Audit

> **Sessions, tokens, and any sensitive material live in `flutter_secure_storage`,
> not Drift.** The request-tracking tables below are non-sensitive status records.

## `export_requests`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Requesting household |
| `requested_at` | INTEGER | no | | epoch-ms |
| `status` | TEXT | no | | requested / ready / delivered / failed |
| `bundle_ref` | TEXT | yes | | Reference to the generated export bundle |
| Standard columns | | | | yes |

## `delete_requests`
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Requesting household |
| `requested_at` | INTEGER | no | | epoch-ms |
| `status` | TEXT | no | | requested / processing / completed |
| `scope` | TEXT | yes | | What is being erased (account/receipts/etc.) |
| Standard columns | | | | yes |

---

# Phase 10 — Reports & Dashboard

## `monthly_snapshots`  (write-once, immutable)
| Column | Type | Null | Key | Description |
|---|---|---|---|---|
| `household_id` | TEXT | no | FK→households.id | Owning household |
| `month` | TEXT | no | | `YYYY-MM` |
| `total_income_minor` | INTEGER | no | | Frozen income total, minor units |
| `total_expense_minor` | INTEGER | no | | Frozen expense total, minor units |
| `net_cash_flow_minor` | INTEGER | no | | income − expense, minor units |
| `breakdown_by_category` | TEXT | yes | | JSON category→amount rollup |
| `currency_code` | TEXT | no | | ISO-4217 |
| `frozen_at` | INTEGER | no | | epoch-ms the month was closed |
| Standard columns | | | | yes (but **never updated** after `frozen_at`) |

> Snapshots are computed by `CalculationService` and stored once; closed months
> don't silently change (guard 11).

---

# Phase 13 — Theme Selection (NOT a Drift table)

Stored in **`shared_preferences`** (light, non-sensitive). Keys:

| Key | Type | Description |
|---|---|---|
| `theme.themeId` | String | Selected named theme/palette id (e.g. `default`) |
| `theme.mode` | String | `theme.mode` enum (system / light / dark) |

See `data-model-overview.md` §9 and the phase plan (Phase 13).

---

## Indexing notes (apply when each table lands)

- FK columns (`household_id`, `category_id`, `goal_id`, `installment_debt_id`,
  `expense_id`) get indexes for list/filter queries.
- `expenses(household_id, date)` and `incomes(household_id, date)` composite
  indexes for month filtering.
- `idempotency_key` unique index on every syncable table + `sync_queue_entries`.
- `monthly_snapshots(household_id, month)` unique.

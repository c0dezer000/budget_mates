# .skill/12-offline-sync-and-local-first-guard.md

## Purpose

Govern local-first behavior, sync-pending indicators, conflict handling, retry,
and data reliability so the app works offline without silent data loss or
duplicates.

## When to use

- Local database, offline writes, sync queue, retry/backoff, conflict handling,
  sync banners and per-record sync status.

## Rules to enforce

1. **Local-first writes** where supported: user actions persist locally
   immediately (Drift/SQLite), then enqueue for sync.
2. **Sync-pending state** is visible: a global `SyncStatusBanner` and per-record
   `RecordSyncChip` ("Saved on this device", "Syncing", "Synced", "Sync issue").
3. **Optimistic UI only when safe.** For derived/server-authoritative values, show
   pending state rather than fabricating a confirmed result.
4. **Server-authoritative derived fields:** when a backend exists, server-computed
   values win; client shows local estimate as pending until confirmed.
5. **Conflict handling rules** are defined per entity (default: last-write-wins
   with audit, or field-merge where safe). Document per entity; surface a calm
   `ConflictResolutionCard` when user input is needed.
6. **Retry/backoff:** exponential backoff with jitter; bounded retries; durable
   queue survives app restart.
7. **No duplicate records on retry:** every write carries a stable
   client-generated idempotency key; server/local dedupe on it.
8. **No silent data loss:** failed syncs remain queued and visible; never drop
   user data silently.
9. Sync status transitions use calm motion (guard 23), noticeable but not
   stressful; reduced-motion safe.

## Files or areas usually affected

- `core/storage/`, `services/sync/`, `core/network/`
- `shared/status/`, `shared/widgets/` (SyncStatusBanner, RecordSyncChip)
- `features/**/data/` repositories

## Common mistakes to prevent

- Optimistic confirmation of server-authoritative values.
- Retries that create duplicate records (no idempotency key).
- Silent drop of failed writes.
- In-memory-only queue lost on restart.
- Hidden sync state (user can't tell what's pending).
- Aggressive/blocking sync animations.

## Required review checklist

- [ ] Local-first write + durable queue.
- [ ] Idempotency key on every sync write; dedupe verified.
- [ ] Sync state visible globally + per record.
- [ ] Conflict rule defined + documented per entity.
- [ ] Backoff/retry bounded; survives restart.
- [ ] No silent data loss; failures stay visible.
- [ ] Sync motion calm + reduced-motion safe.

## Required output format

Router implementation/review format; include the conflict strategy and
idempotency approach for affected entities.

## Testing expectations

- Offline write → reconnect → single synced record (no duplicate).
- Retry/backoff tests; restart-persistence of queue.
- Conflict resolution tests per defined rule.
- Offline/sync test matrix in Phase 11.

## Phase-gate impact

Offline phase fails if retries duplicate records, data can be silently lost, or
sync state is not visible.

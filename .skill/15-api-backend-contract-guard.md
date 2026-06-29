# .skill/15-api-backend-contract-guard.md

## Purpose

Keep client–backend contracts explicit, versioned, and consistent so the app
stays local-first while integrating cleanly with a server when present. Until a
backend exists, define contracts as the source of truth for future integration.

## When to use

- Any feature that will sync, fetch, or persist remotely.
- Defining/changing DTOs, endpoints, error formats, or auth contracts.

## Rules to enforce

1. **Contract-first:** document each endpoint (method, path, request, response,
   errors, auth, idempotency) in `docs/api-contracts/` before client code.
2. **Money over the wire = integer minor units + currency code.** Never floats.
3. **Server-authoritative derived values** (totals, balances, progress) — client
   treats local versions as estimates until confirmed (guard 12).
4. **Idempotency keys** on all create/sync writes (guard 12); contract specifies
   dedupe behavior.
5. **Stable, versioned schema:** additive changes preferred; breaking changes
   require a version bump and migration note.
6. **Consistent error envelope** (code, message, details) mapped to typed domain
   errors in `core/errors/`.
7. DTOs live in `data/` and are mapped to domain entities — domain never depends
   on transport shapes.
8. Auth contract uses secure tokens (guard 14); no secrets in URLs/logs.
9. Household-first: API may carry audit metadata, but the client must not render
   it as attribution (guard 02).
10. Until backend is built, mark related capabilities with the correct status
    label (e.g. "Planned but not started", "Implemented through local database").

## Files or areas usually affected

- `core/network/`, `core/errors/`, `core/config/`
- `features/**/data/` DTOs + mappers + remote sources
- `services/sync/`
- `docs/api-contracts/`

## Common mistakes to prevent

- Float money in payloads.
- Domain entities coupled to DTO/JSON shapes.
- Missing idempotency keys.
- Ad-hoc error shapes per endpoint.
- Breaking schema changes without versioning.
- Surfacing audit metadata from API as blame UI.

## Required review checklist

- [ ] Endpoint documented before implementation.
- [ ] Money = int minor units + currency.
- [ ] Idempotency + dedupe specified.
- [ ] Error envelope mapped to typed errors.
- [ ] DTO↔domain mapping; no leakage into domain.
- [ ] Versioning/migration noted for changes.
- [ ] Capability status labels updated.

## Required output format

Router implementation/review format + Capability Documentation Format for the
endpoint(s); include request/response examples (minor units).

## Testing expectations

- Serialization/deserialization tests for DTOs.
- Mapper tests (DTO↔domain).
- Contract/error-handling tests; idempotency behavior tests.

## Phase-gate impact

A phase involving remote integration fails its gate without documented contracts,
minor-unit money, idempotent writes, and mapper tests.

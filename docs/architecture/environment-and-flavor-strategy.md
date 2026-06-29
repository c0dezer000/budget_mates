# Environment & Flavor Strategy (Phase 0)

> Records how builds are configured across environments. No secrets are committed;
> secrets load at runtime via `flutter_secure_storage` / platform config
> (guard 14). Defined now, wired in Phase 1, fully exercised in Phase 12.

## Flavors

Three flavors, isolated app ids so they can coexist on one device:

| Flavor | Purpose | App id suffix | Default backend |
|---|---|---|---|
| `dev` | local development | `.dev` | local-first; mock/local backend |
| `staging` | QA / UAT (Phase 11) | `.staging` | staging backend (when it exists) |
| `prod` | release | (none) | production backend |

## Selecting a flavor

- Run: `flutter run --flavor dev -t lib/main_dev.dart` (and `_staging`, `_prod`).
- Each `main_<flavor>.dart` sets an `AppEnvironment` value, then calls a shared
  `bootstrap(env)` — there is **one** app bootstrap, not three forks (guard 18).

## Configuration (compile-time, non-secret)

- Non-secret config (base URL, flags, env name) passed via
  `--dart-define`/`--dart-define-from-file` per flavor; never hardcoded per build.
- An `AppConfig` object (Phase 1) exposes typed config read from these defines.

## Secrets (never in the repo)

- Secrets/tokens are stored at runtime in `flutter_secure_storage`; never in
  `shared_preferences`, source, or `--dart-define` baked into a public build.
- No `.env` with real secrets is committed. A `.env.example` (keys only) may be
  added when a backend lands.

## Logging & monitoring per environment

- `dev`/`staging`: verbose logging via the logger abstraction (no `print`).
- `prod`: scrubbed logging; crash/error/performance monitoring configured in
  Phase 12 (guard 19). No PII or audit metadata in logs (guard 14, Risk R10).

## Targets

- Android + iOS are the shipping targets. Web is **layout preview only** — not a
  supported flavor for release.

## Phase notes

- Phase 1: implement `main_<flavor>.dart` + `AppConfig` + `AppEnvironment`.
- Phase 12: signing config, store configs, monitoring keys wired per flavor.

# .skill/05-flutter-dart-mobile-architecture-guard.md

## Purpose

Keep the codebase clean, maintainable, testable, and production-ready using a
feature-first Flutter/Dart architecture with centralized tokens, consistent state
management, and clear layering.

## When to use

- Any new feature module, service, repository, provider, or route.
- Any architectural decision (state management, navigation, persistence, DI).
- Any refactor of structure or layering.

## Rules to enforce

### Stack
- Flutter (stable channel) + Dart. Targets: Android, iOS. Web = quick preview
  only.

### Recommended architecture decisions (confirm in Phase 0, record in docs/architecture)
- **State management:** Riverpod (`flutter_riverpod`) — testable, compile-safe,
  good for derived/async state. Keep one approach app-wide.
- **Navigation:** `go_router` — declarative routes, deep links, typed nav.
- **Local persistence:** Drift (SQLite) for relational, transactional financial
  data; `flutter_secure_storage` for secrets/tokens; `shared_preferences` for
  light prefs. (See `12-offline-sync-and-local-first-guard.md`.)
- **DI:** via Riverpod providers (avoid a second DI framework).
- **Immutability:** value objects/models immutable (e.g. `freezed` or sealed
  classes); copyWith for updates.

### Layering (feature-first)
```
features/<feature>/
  data/        -> models, DTOs, mappers, repositories (impl), local/remote sources
  domain/      -> entities, value objects, use cases, repository interfaces
  presentation/-> screens, widgets, controllers/providers, state
```
- Presentation never talks to data sources directly — go through domain/repos.
- Business logic and money math live in domain/services, not widgets.

### Cross-cutting
- Centralized design tokens + motion tokens (no hardcoded styling).
- Tailwind-like utilities only when token-backed (see guard 21).
- Reusable widgets only when applicable (see guard 22).
- Consistent error/loading/empty/offline states.
- SafeArea + keyboard-safe forms + bottom sheets for Add flows.
- Optimized list rendering (`ListView.builder`, keys, const constructors,
  avoid rebuild storms).
- Flutter-native animations preferred (see guard 23).

### Quality gates
- Lints enforced (`flutter_lints` + project rules); `dart format` clean.
- No `print` in production code; use a logger abstraction.
- No business logic in `main.dart`.

## Files or areas usually affected

- `lib/main.dart`, `lib/app/`, `lib/core/`, `lib/shared/`, `lib/features/`,
  `lib/services/`
- `analysis_options.yaml`, `pubspec.yaml`
- `docs/architecture/`

## Common mistakes to prevent

- Mixing state-management approaches.
- Widgets calling repositories/HTTP directly.
- God files / feature logic in shared.
- Money math in widgets.
- Adding heavy packages without justification.
- Rebuild-heavy lists without `.builder`/keys.

## Required review checklist

- [ ] Correct layer placement (data/domain/presentation).
- [ ] Single state-management approach used.
- [ ] No business/money logic in widgets.
- [ ] Tokens used; no hardcoded styling.
- [ ] Lints + format clean.
- [ ] List rendering optimized; const where possible.
- [ ] New architectural decisions documented.

## Required output format

Router implementation/review format + the file ownership check (guard 18) for any
new file.

## Testing expectations

- Unit tests for domain/use cases/services.
- Widget tests for reusable UI.
- Integration tests for critical flows.
- New providers/repositories must be testable (no hidden singletons/statics).

## Phase-gate impact

A phase fails if layering is violated, multiple state approaches appear, lints
fail, or architectural decisions are undocumented.

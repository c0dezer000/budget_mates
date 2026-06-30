# .skill/18-file-creation-and-functionality-ownership-guard.md

## Purpose

Prevent duplicate files and overlapping responsibilities by forcing an ownership
check **before** any file is created or refactored. Establish clear ownership of
each piece of functionality.

## When to use

**Before** creating or refactoring any: file, widget, reusable component,
animation helper, service, repository, provider, route, utility, model, or test.

## Rules to enforce

1. Always output the router's mandatory response header first, then the **file
   ownership check** before creating/refactoring:

```txt
Existing files searched:
Existing similar files found:
Functionality ownership assessment:
Reuse / extend / refactor / create decision:
Reason a new file is needed:
Duplication risks:
Files to create:
Files to modify:
Files not to touch:
Testing needed:
```

2. **Search first** (Glob/Grep) for existing widgets, components, services,
   providers, validators, routes, models, calculation logic that may already own
   the functionality.
3. **Decision order:** Reuse → Extend → Refactor → Create. Create only when none
   of the first three fit, and state why.
4. **Single ownership:** each piece of functionality has exactly one owning file
   (one money formatter, one calculation service, one status mapper, one
   bottom-sheet wrapper, etc.).
5. **Feature vs shared placement:** feature-specific code stays in its feature;
   promote to `shared/` only when used by 2+ features (guard 22).
6. Never create duplicate calculation/validation/format/status/animation logic
   (coordinate with guards 11, 22, 17).
7. Name files by responsibility; avoid `utils2`, `helpers_new`, `final_*`.

## Files or areas usually affected

- Anywhere a new file might be created; especially `shared/`, `services/`,
  `core/`.

## Common mistakes to prevent

- Creating `MoneyText2` / `AppButtonNew` duplicates.
- A second calculation path for an existing derived value.
- Putting reusable logic in a feature when a shared owner exists (or vice versa).
- Skipping the search step.

## Required review checklist

- [ ] File ownership check output before creation.
- [ ] Searched for existing owners (Glob/Grep) — results listed.
- [ ] Reuse/extend/refactor considered before create.
- [ ] Single ownership preserved; no duplicate logic.
- [ ] Correct feature vs shared placement.
- [ ] Testing-needed line filled.

## Required output format

The router's mandatory response header **first**, then the file ownership check
block (above), then the remaining implementation format.

## Testing expectations

- New shared/owned logic has tests per guard 16.
- Refactors that consolidate duplicates keep tests green.

## Phase-gate impact

A phase fails its gate if duplicate ownership/files were introduced or the
ownership check was skipped for new files.

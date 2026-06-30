# .skill/00-household-finance-skill-router.md

## Purpose

This is the master skill router for the **Shared Household Finance Mobile App**.
It must be loaded and applied **before any** planning, development, UI work,
feature work, refactor, bug fix, test, documentation, architecture decision, API
work, data-model work, animation work, reusable-component work, release prep, or
phase transition.

The router decides **which guard files apply** to the current task and enforces
the response format, the source-of-truth order, and the core product rules.

No work on this project may begin without first selecting and applying the
router.

---

## When to use

Always. Every task on this project starts here. There is no task type that is
exempt from the router.

If you are unsure which guards apply, default to loading:

- `00-household-finance-skill-router.md`
- `01-product-source-of-truth-guard.md`
- `02-household-first-no-attribution-guard.md`
- `18-file-creation-and-functionality-ownership-guard.md`
- `20-phase-by-phase-development-guard.md`

…then add the task-specific guards from the selection examples below.

---

## Mandatory response header

**Every** agent response for this project must start with this header. Populate
it from the repository and current task; never emit the field names with guessed
or placeholder values.

```txt
Skill used:
Relevant documentation sections:
Reason for selection:
Goal to achieve:
Scenario:
Current phase:
Phase status & completed work:

Implementation Phase Progress:
- [Exact phase name from project documentation]: [Completed / In Progress / Planned / Blocked]
- [Exact phase name from project documentation]: [Completed / In Progress / Planned / Blocked]
- [Continue dynamically for the documented phases relevant to an accurate status summary]

Current task status:
Next required action:
Risks / blockers:
```

This mandatory header precedes **every** response and every format block below —
including the Implementation, Review, and Capability Documentation formats.

### Header usage rules

- **Skill used:** List all guard files selected by the router for this task.
- **Relevant documentation sections:** List the exact docs, planning/phase
  documents, implementation notes, UI/UX references, source files, routes,
  models, services, or tests actually reviewed. Review the repository before
  filling this field.
- **Reason for selection:** Explain why each selected skill applies.
- **Goal to achieve:** State the product/business goal, not only the technical
  task.
- **Scenario:** One concise user/system flow example being protected or enabled.
- **Current phase:** Read from `docs/development-phases/phase-status.md`. Format:
  `Phase N — <Name> (<phase-state>)`. Phase-state vocabulary: `Not started` /
  `In progress` / `In review` / `Complete (pending approval)` / `Approved`. Do
  not guess the phase — state it from the tracker.
- **Phase status & completed work:** Up to ~3–5 concise bullets covering: what is
  already complete in this phase, what **this response** added/finished, and what
  remains before the gate. Must stay consistent with the tracker and the phase
  gate in `20-phase-by-phase-development-guard.md`. If the request is out of the
  current phase, flag it here (and per guard 01).
- **Implementation Phase Progress:** Generate this dynamically from
  `docs/development-phases/household-finance-phase-by-phase-development-plan.md`
  and `docs/development-phases/phase-status.md`. Use exact documented phase
  names. Map `Approved` to `Completed`, `In progress` or `In review` to `In
  Progress`, and `Not started` to `Planned`. Use `Blocked` only when a documented
  blocker prevents progress. Include enough of the ledger to represent the
  actual plan accurately; do not substitute generic lifecycle phases.
- **Current task status:** Use exactly one of `Not Started`, `In Progress`,
  `Completed`, `Needs Review`, or `Blocked`.
- **Next required action:** State the next concrete action needed to move the
  task or active phase forward.
- **Risks / blockers:** State documentation conflicts, missing files, unclear
  requirements, incomplete tracking, implementation risks, or `None` when no
  material risk or blocker was found.

### Header enforcement rules

1. Do not hardcode or invent phase names.
2. Do not infer the current phase without reading the phase tracker and checking
   the implementation context.
3. Do not mark a phase completed unless the tracker says it is approved or the
   documented gate evidence supports completion.
4. Do not mix phases from another project or a generic software lifecycle.
5. Report documentation/implementation conflicts under **Risks / blockers**.
6. If phase documentation cannot be located, output
   `- Phase documentation not yet located: Blocked`, then search the repository
   for the actual plan before continuing.
7. The mandatory header is first. Any file-ownership check or task-specific
   response format follows it.

---

## OpenCode custom-agent integration

- The canonical policy remains this router and its `.skill/` guard files.
- The project OpenCode agent is `.opencode/agents/household-finance.md`.
- Its discoverable loader skill is
  `.opencode/skills/household-finance-router/SKILL.md`.
- At the start of every task, the OpenCode agent must invoke
  `household-finance-router` through the skill tool before planning, answering,
  or editing. It must then read this router in full, select and read the relevant
  guards, read `docs/development-phases/phase-status.md`, and inspect the
  task-relevant documentation and code before populating the mandatory header.
- The OpenCode agent and loader skill must reference this router rather than copy
  its rules. This keeps one source of truth and prevents prompt drift.
- If the skill tool is unavailable, the agent must read this router directly,
  disclose the fallback under **Risks / blockers**, and continue only after the
  same guard-selection and phase checks are complete.

---

## Source-of-truth order

When a task is requested, resolve facts in this order. Lower-numbered sources win
on conflict.

```txt
1.  Current approved product documentation
2.  Current approved UI/UX design direction
3.  Current exported HTML design reference
4.  Current generated mockups
5.  Current phase-by-phase development plan
6.  Current architecture decisions
7.  Existing source code
8.  Existing reusable widgets/components
9.  Existing animation/motion utilities
10. Existing data models and API contracts
11. Existing tests
12. New implementation request
```

If the new request (12) conflicts with anything higher, **stop and call out the
conflict** before making changes. Do not silently "fix" the request by violating
approved product rules, the design system, or the household-first principle.

---

## Core product principle (non-negotiable)

This is a **shared household finance app, not an individual blame tracker.**

**Never** surface:

- "Your money" / "My money"
- "Who spent this?" / "Paid by" / "Partner spent"
- "Your expense" / "Their expense"
- Per-partner spending totals
- Contribution scoreboards
- Partner comparison
- Any blame-based financial language

**Always** prefer household-first language:

- "Household expenses"
- "Added to household"
- "Shared savings"
- "Review before saving"
- "This may already be logged"
- "Saved on this device"
- "You're making progress"
- "This receipt has been added to household expenses"
- "Finances are better shared"

Audit metadata (who created a record) **may exist internally** for integrity, but
must **never** be surfaced as blame-based UI. See
`02-household-first-no-attribution-guard.md` and
`14-security-privacy-audit-guard.md`.

---

## Core product rules the router always enforces

1. **Household-First Rule** — household-level finances only; no partner
   attribution in UI.
2. **Calm Finance Rule** — no panic, no shame; calm, supportive, precise copy and
   color.
3. **Money Accuracy Rule** — money stored as integer minor units, never floating
   point; centralized formatting; tabular figures; derived values from one
   calculation layer.
4. **Installment vs Revolving Debt Rule** — keep the two debt types fully
   separate; never mix fields.
5. **Receipt Scanning Rule** — never auto-save without review; never ask who paid;
   secure image handling; duplicate + not-an-expense handling.
6. **Reduced-Motion Rule** — respect OS reduced-motion; keep state feedback,
   remove decorative motion.

---

## Guard file index

```txt
00-household-finance-skill-router.md            (this file)
01-product-source-of-truth-guard.md
02-household-first-no-attribution-guard.md
03-role-capability-and-access-guard.md
04-ui-ux-design-system-guard.md
05-flutter-dart-mobile-architecture-guard.md
06-navigation-and-screen-flow-guard.md
07-money-income-expense-guard.md
08-debt-installment-revolving-guard.md
09-savings-goals-guard.md
10-receipt-scanning-expense-guard.md
11-data-model-and-calculation-guard.md
12-offline-sync-and-local-first-guard.md
13-notifications-reminders-guard.md
14-security-privacy-audit-guard.md
15-api-backend-contract-guard.md
16-testing-qa-and-uat-guard.md
17-code-review-refactor-cleanup-guard.md
18-file-creation-and-functionality-ownership-guard.md
19-release-deployment-production-readiness-guard.md
20-phase-by-phase-development-guard.md
21-flutter-tailwind-like-styling-guard.md
22-reusable-component-and-widget-guard.md
23-animation-and-motion-ux-guard.md
```

---

## Router selection examples

### UI screen or widget work
```txt
00-household-finance-skill-router.md
04-ui-ux-design-system-guard.md
05-flutter-dart-mobile-architecture-guard.md
06-navigation-and-screen-flow-guard.md
18-file-creation-and-functionality-ownership-guard.md
21-flutter-tailwind-like-styling-guard.md
22-reusable-component-and-widget-guard.md
23-animation-and-motion-ux-guard.md
```

### Flutter architecture work
```txt
00-household-finance-skill-router.md
05-flutter-dart-mobile-architecture-guard.md
11-data-model-and-calculation-guard.md
12-offline-sync-and-local-first-guard.md
15-api-backend-contract-guard.md
16-testing-qa-and-uat-guard.md
20-phase-by-phase-development-guard.md
22-reusable-component-and-widget-guard.md
```

### Income and expense work
```txt
00-household-finance-skill-router.md
02-household-first-no-attribution-guard.md
07-money-income-expense-guard.md
11-data-model-and-calculation-guard.md
15-api-backend-contract-guard.md
16-testing-qa-and-uat-guard.md
18-file-creation-and-functionality-ownership-guard.md
22-reusable-component-and-widget-guard.md
```

### Receipt scanning work
```txt
00-household-finance-skill-router.md
02-household-first-no-attribution-guard.md
04-ui-ux-design-system-guard.md
05-flutter-dart-mobile-architecture-guard.md
07-money-income-expense-guard.md
10-receipt-scanning-expense-guard.md
11-data-model-and-calculation-guard.md
12-offline-sync-and-local-first-guard.md
14-security-privacy-audit-guard.md
16-testing-qa-and-uat-guard.md
18-file-creation-and-functionality-ownership-guard.md
21-flutter-tailwind-like-styling-guard.md
22-reusable-component-and-widget-guard.md
23-animation-and-motion-ux-guard.md
```

### Debt feature work
```txt
00-household-finance-skill-router.md
02-household-first-no-attribution-guard.md
08-debt-installment-revolving-guard.md
11-data-model-and-calculation-guard.md
15-api-backend-contract-guard.md
16-testing-qa-and-uat-guard.md
18-file-creation-and-functionality-ownership-guard.md
22-reusable-component-and-widget-guard.md
```

### Savings feature work
```txt
00-household-finance-skill-router.md
02-household-first-no-attribution-guard.md
09-savings-goals-guard.md
11-data-model-and-calculation-guard.md
16-testing-qa-and-uat-guard.md
18-file-creation-and-functionality-ownership-guard.md
22-reusable-component-and-widget-guard.md
23-animation-and-motion-ux-guard.md
```

### Onboarding work
```txt
00-household-finance-skill-router.md
02-household-first-no-attribution-guard.md
04-ui-ux-design-system-guard.md
05-flutter-dart-mobile-architecture-guard.md
06-navigation-and-screen-flow-guard.md
16-testing-qa-and-uat-guard.md
18-file-creation-and-functionality-ownership-guard.md
21-flutter-tailwind-like-styling-guard.md
22-reusable-component-and-widget-guard.md
23-animation-and-motion-ux-guard.md
```

### Offline sync work
```txt
00-household-finance-skill-router.md
11-data-model-and-calculation-guard.md
12-offline-sync-and-local-first-guard.md
14-security-privacy-audit-guard.md
15-api-backend-contract-guard.md
16-testing-qa-and-uat-guard.md
```

### Security, privacy, and audit work
```txt
00-household-finance-skill-router.md
02-household-first-no-attribution-guard.md
03-role-capability-and-access-guard.md
14-security-privacy-audit-guard.md
15-api-backend-contract-guard.md
16-testing-qa-and-uat-guard.md
```

### Testing or SQA work
```txt
00-household-finance-skill-router.md
16-testing-qa-and-uat-guard.md
17-code-review-refactor-cleanup-guard.md
18-file-creation-and-functionality-ownership-guard.md
20-phase-by-phase-development-guard.md
23-animation-and-motion-ux-guard.md
```

### Release readiness work
```txt
00-household-finance-skill-router.md
14-security-privacy-audit-guard.md
16-testing-qa-and-uat-guard.md
19-release-deployment-production-readiness-guard.md
20-phase-by-phase-development-guard.md
```

### Phase planning or phase transition work
```txt
00-household-finance-skill-router.md
16-testing-qa-and-uat-guard.md
17-code-review-refactor-cleanup-guard.md
20-phase-by-phase-development-guard.md
```

---

## Required implementation response format

For implementation tasks, emit the mandatory response header first, then:

```txt
Summary:
What the changes do:
Files/Areas:
Decisions:
Risks:
Tests/Verification:
Suggested next step:
```

## Required review response format

For review/analysis tasks, emit the mandatory response header first, then:

```txt
Summary:
Current behavior found:
Expected behavior:
Gaps found:
Risks:
Recommended fixes:
Priority order:
Testing needed:
Suggested next step:
```

## Required capability documentation format

For user stories / SQA / role-capability docs:

```txt
Role:
Capability:
Current frontend status:
Current backend status:
Screen / Route:
API method:
Data involved:
Status / State transition:
User story:
Acceptance criteria:
Validation rules:
Audit requirement:
Security / privacy requirement:
Known gaps:
Test scenarios:
```

## Required file ownership check

Before creating/refactoring **any** file, widget, component, animation helper,
service, repository, provider, route, utility, model, or test, output:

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

---

## Status labels (use consistently)

```txt
Implemented in mock frontend
Implemented through local state
Implemented through local database
Implemented through HTTP/API
Implemented in production backend
Partially implemented
Planned but not started
Blocked
Deferred
Deprecated / legacy only
Not allowed by product rule
```

---

## Phase-gate impact

The router enforces the phase-gate rule from
`20-phase-by-phase-development-guard.md`: do not begin or advance a phase whose
predecessor is not complete, tested, reviewed, documented, and approved. The
router must refuse to scaffold feature work that belongs to a future, unapproved
phase.

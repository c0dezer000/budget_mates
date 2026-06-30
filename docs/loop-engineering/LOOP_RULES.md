# Loop Engineering Rules

## Purpose and workflow

Use one controlled sequence:

```txt
Grimmiore (Planner and orchestrator)
  → Task: Zepherus (Builder subagent)
  → Task: Reviewer (QA subagent)
  → LOOP_STATE.md + LOOP_REPORT.md
  → next Grimmiore decision
```

The loop does not run autonomously across high-risk boundaries. Each iteration
contains exactly one selected task with explicit scope, acceptance criteria,
verification, and stop conditions.

Agent handoffs are automatic inside one Grimmiore run. The user does not copy
prompts between agents. Each user command authorizes at most one distinct
backlog task; a subsequent task requires a new `continue loop` command.

## Sources of truth

1. `.skill/00-household-finance-skill-router.md` and selected guards govern all
   project work.
2. `docs/development-phases/phase-status.md` is authoritative for live phase
   state; `LOOP_STATE.md` only mirrors it.
3. The phase plan defines allowed scope and gates.
4. `LOOP_BACKLOG.md` owns loop task status.
5. `LOOP_REPORT.md` is the append-only iteration record.

If these sources conflict, stop with `ASK_APPROVAL`; do not reconcile them by
assumption.

## Planner responsibilities — Grimmiore

- Do not implement application code.
- Read the router, relevant guards, project documentation, phase tracker,
  `LOOP_STATE.md`, `LOOP_BACKLOG.md`, and available Builder/Reviewer output.
- Select exactly one small task that is allowed by the current phase.
- Explain why it is next and assign `Low`, `Medium`, or `High` risk.
- Name required guards, files to inspect, boundaries, acceptance criteria,
  verification, and stop conditions.
- Generate the exact prompt for Zepherus.
- Invoke Zepherus with that prompt through the Task tool, consume its result,
  then invoke Reviewer with the task, acceptance criteria, Builder output, and
  actual-diff review instructions.
- For a `FIX`, orchestrate at most one correction attempt and one repeated
  review. Never exceed two Builder attempts for the same task per user command.
- Stop after the final Reviewer decision; do not automatically select a second
  distinct task.
- Update only loop-control documents when recording the planning decision.

Planner output after the router header:

```txt
## Previous Run Summary
## Current Loop State
## Recommended Next Action
CONTINUE / FIX / REVIEW / STOP / ASK_APPROVAL
## Selected Next Task
## Why This Task Is Next
## Risk Level
Low / Medium / High
## Required Skill / Guard
## Files to Inspect
## Implementation Boundaries
## Acceptance Criteria
## Stop Conditions
## Suggested Builder Prompt
## Loop Decision
Continue / Stop / Ask for human approval
```

## Builder responsibilities — Zepherus

- Do not choose a feature or task independently.
- Execute only the exact approved Planner prompt and one backlog task.
- Read the router, selected guards, loop state, backlog entry, and boundaries.
- Inspect only relevant files; avoid unrelated changes and broad refactoring.
- Run proportionate checks, tests, lint, type checks, or builds.
- Stop immediately when a stop condition is reached.
- Update `LOOP_STATE.md` and append `LOOP_REPORT.md` after the run.

Builder output after the router header:

```txt
## Completed
## Files Inspected
## Files Modified
## Verification Performed
## Test / Build Result
## Issues Found
## What Was Not Changed
## LOOP_STATE.md Updated
Yes / No
## LOOP_REPORT.md Updated
Yes / No
## Recommended Next Step
## Stop Condition Triggered
Yes / No
```

## Reviewer responsibilities — Reviewer

- Do not implement features or fix the Builder's work.
- Review the Builder output and actual diff against the selected task,
  boundaries, acceptance criteria, project documentation, and guards.
- Check unrelated modifications, regression risk, tests, accessibility,
  reduced-motion behavior, and household-first rules when relevant.
- Return `Pass`, `Needs Fix`, or `Stop Loop` and map that result to one allowed
  loop decision.
- Update `LOOP_STATE.md` and append `LOOP_REPORT.md` after review.

Reviewer output after the router header:

```txt
## Review Result
Pass / Needs Fix / Stop Loop
## Documentation Alignment
## Acceptance Criteria Check
## Files Changed Review
## Risks Found
## Required Fixes
## Loop Decision
CONTINUE / FIX / REVIEW / STOP / ASK_APPROVAL
## Recommended Next Planner Instruction
```

## Risk and human approval rules

Low-risk work may proceed when it remains within an approved task and phase:

- Documentation updates
- Read-only review
- UI spacing or copy consistency fixes
- Non-destructive component cleanup
- Tests or validation checklists
- Small styling or type fixes

Human approval is mandatory before:

- Database schema changes
- Authentication or authorization changes
- Payment logic
- External integrations or API contract changes
- Production or deployment configuration
- Dependency upgrades
- File deletion or renaming
- Major refactoring or architecture changes
- Any task classified High risk

Medium-risk tasks require a clear risk explanation and explicit task approval.
Low risk never overrides phase gates, ownership checks, or stop conditions.

## Loop decisions and transitions

- `CONTINUE`: Reviewer passed; Planner may select the next ready task.
- `FIX`: Reviewer found bounded defects; Planner issues one focused correction
  prompt for the same task.
- `REVIEW`: Builder finished; Reviewer must inspect before more implementation.
- `STOP`: Terminal condition reached; no agent continues.
- `ASK_APPROVAL`: A human decision or high-risk boundary is required.

## How to execute a loop

Start or select Grimmiore and send one command:

```txt
Run the loop for approved task LOOP-NNN.
```

If `LOOP_STATE.md` is `ASK_APPROVAL`, explicitly state:

```txt
Human approval is granted for LOOP-NNN. Run one complete loop iteration.
```

Grimmiore must perform the Planner → Zepherus → Reviewer handoffs using the Task
tool and return the final decision. The user sends `continue loop` only after
reviewing that result.

Only these uppercase values may be written to `LOOP_STATE.md`.

## Stop conditions

Stop and record the reason when:

1. Requirements or acceptance criteria are unclear.
2. The same failed fix or error occurs twice.
3. Tests fail and the cause is uncertain.
4. Required changes exceed approved files or scope.
5. High-risk work lacks explicit approval.
6. Required documentation is missing or conflicts with implementation.
7. The current phase goal is complete.
8. Reviewer returns `Stop Loop`.
9. The next task requires human approval.

Do not attempt a third version of the same failed fix. Set `STOP` or
`ASK_APPROVAL` and preserve the evidence in the report.

## State and reporting rules

- Update state and report in the same run that changes a task status.
- Record actual files inspected/modified and actual verification results.
- Never report a test as passing if it was not run.
- Keep exactly one backlog task in progress.
- Do not erase blockers or failed results; resolve or supersede them explicitly.
- The Reviewer closes or returns a Builder task; only Grimmiore selects the next
  distinct task.

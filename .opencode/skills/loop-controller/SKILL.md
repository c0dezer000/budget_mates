---
name: loop-controller
description: Enforce the controlled Planner-to-Builder-to-Reviewer engineering loop, persistent loop state, single-task scope, approvals, verification, and stop conditions. Use for every loop planning, implementation, review, or state-update run.
---

# Control the engineering loop

## Required read order

1. Invoke `household-finance-router` and read
   `.skill/00-household-finance-skill-router.md` in full.
2. Read every task-relevant guard selected by the router.
3. Read `docs/development-phases/phase-status.md` and the relevant phase-plan
   section.
4. Read `docs/loop-engineering/LOOP_RULES.md`, `LOOP_STATE.md`, and
   `LOOP_BACKLOG.md`.
5. Read the previous relevant entries in `LOOP_REPORT.md` and any supplied
   Planner, Builder, or Reviewer output.

## Execution contract

- Follow the assigned role: Grimmiore plans, Zepherus builds, Reviewer verifies.
- Grimmiore must invoke Zepherus and Reviewer through the Task tool so Builder
  and Reviewer prompts/results remain inside the same controlled run.
- Work on exactly one selected backlog task per run.
- Use small, verifiable changes and stay inside documented files and boundaries.
- Apply acceptance criteria and stop conditions before acting.
- Update `LOOP_STATE.md` and append `LOOP_REPORT.md` after each completed role
  run. Keep `docs/development-phases/phase-status.md` authoritative for phase
  state.
- Use only `CONTINUE`, `FIX`, `REVIEW`, `STOP`, or `ASK_APPROVAL` as the loop
  decision.
- End after the final review decision. Do not start another distinct backlog
  task until the user sends a new command.

## Mandatory controls

Do not:

- Perform unapproved broad refactoring or multiple feature changes.
- Change database schema, authentication, authorization, payment logic, API
  contracts, external integrations, dependencies, production configuration, or
  deployment configuration without explicit human approval.
- Delete or rename major files without explicit human approval.
- Continue when requirements, scope, or acceptance criteria are unclear.
- Retry after the same failed fix or error has occurred twice.
- Advance beyond the current approved phase.

When a control is triggered, stop work, preserve evidence in the loop report,
set `ASK_APPROVAL` or `STOP`, and state the required human decision.

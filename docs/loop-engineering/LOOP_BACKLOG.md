# Loop Backlog

> Only one task may be in progress. Grimmiore selects the next task; Zepherus
> must not select work independently. Risk and phase checks are mandatory.

## Ready for implementation

### LOOP-002 — Phase 1 implementation-gap review

- **Status:** Ready
- **Type:** Read-only review
- **Description:** Compare the Phase 1 gate and design/motion documentation with
  the current shell, theme, motion, shared widget, and widget-test files. Record
  evidence-based gaps without changing code or phase status.
- **Risk level:** Low
- **Required skill/guard:** `household-finance-router`, `loop-controller`, guards
  01, 04, 05, 06, 16, 17, 20, 21, 22, and 23
- **Files likely involved:** `docs/development-phases/phase-status.md`, the Phase
  1 section of the development plan, `docs/ui-ux/**`, `lib/app/**`,
  `lib/shared/**`, and `test/widget/**`
- **Acceptance criteria:** Every Phase 1 checklist item is classified as
  evidenced, partial, missing, or not verifiable; findings cite files; no code,
  phase tracker, or application documentation is changed.
- **Stop conditions:** Missing/conflicting Phase 1 requirements; review expands
  beyond Phase 1; a proposed fix is attempted; application files would change.

## In progress

None.

## Completed

### LOOP-001 — Loop-engineering control-plane setup

- **Status:** Completed
- **Type:** Workflow configuration and documentation
- **Description:** Create persistent loop state, backlog, report, rules,
  controller skill, and Planner/Builder/Reviewer role instructions.
- **Risk level:** Low
- **Required skill/guard:** `household-finance-router`; guards 01, 16, 17, 18,
  and 20
- **Files likely involved:** `docs/loop-engineering/**`, `.opencode/agents/**`,
  and `.opencode/skills/loop-controller/SKILL.md`
- **Acceptance criteria:** Required files exist; roles are separated; decisions,
  approvals, and stop rules are explicit; OpenCode discovers all artifacts; no
  application logic changes.
- **Stop conditions:** Existing equivalent workflow found; invalid OpenCode
  configuration; requirement conflict affecting application architecture.

## Blocked

None.

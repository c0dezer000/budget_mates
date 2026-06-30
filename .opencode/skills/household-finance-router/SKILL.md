---
name: household-finance-router
description: Load and enforce the canonical Shared Household Finance Mobile App skill router before every project task, including planning, implementation, review, testing, documentation, architecture, and phase tracking.
---

# Load the household-finance router

1. Read `.skill/00-household-finance-skill-router.md` in full before planning,
   answering, editing, or invoking another agent.
2. Select and read every guard required by that router for the current task.
3. Read `docs/development-phases/phase-status.md`, the binding phase-plan section,
   and the task-relevant documentation and code.
4. Start every response with the router's complete mandatory response header and
   populate it only from reviewed evidence.
5. Apply the router's source-of-truth order, phase gate, file-ownership check,
   product rules, and task-specific response format.
6. Keep `.skill/00-household-finance-skill-router.md` authoritative. Do not copy
   or redefine its policy in this loader.

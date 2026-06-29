# .skill/03-role-capability-and-access-guard.md

## Purpose

Define household roles and what each role can do, without turning roles into a
surveillance or blame mechanism. Members of a household are collaborators with
shared visibility, not audited individuals.

## When to use

- Designing household membership, invites, and permissions.
- Any capability that creates, edits, archives, or deletes household data.
- Settings, privacy, export, and delete flows.
- API contract work that involves authorization.

## Rules to enforce

1. Default model: a household has members who **share full visibility** of
   household finances. There is no per-member spending wall and no per-member
   blame view.
2. Recommended roles (minimal):
   - **Owner / Admin** — can manage household, invites, currency, delete
     household, export data, remove members.
   - **Member** — can create/edit household financial records, contribute to
     savings, log payments, scan receipts.
   - (Optional later) **Viewer** — read-only; deferred unless a product need
     appears.
3. Capability checks happen in the domain/service layer and (eventually) on the
   backend — never trust the client UI alone for authorization.
4. Roles control **capabilities**, never **attribution display**. A role must
   not unlock "see who spent what" — that view does not exist.
5. Sensitive/destructive actions (delete household, export all data, remove
   member) require Owner/Admin and explicit confirmation.
6. Every capability must be documented using the router's **Capability
   Documentation Format** with current frontend/backend status labels.

## Files or areas usually affected

- `features/onboarding/`, `features/settings/`
- `core/` auth/session, `services/` authorization helpers
- Data models: household, member, role
- `docs/architecture/` capability matrix

## Common mistakes to prevent

- Using roles to expose attribution ("admin can see who spent").
- Enforcing permissions only in the UI.
- Over-engineering a complex RBAC system in early phases.
- Allowing destructive actions without confirmation or role check.

## Required review checklist

- [ ] Capability mapped to a role and documented with status labels.
- [ ] Authorization enforced in domain/service layer, not just UI.
- [ ] No role unlocks attribution/blame views.
- [ ] Destructive actions gated by role + confirmation.
- [ ] Capability matrix in `docs/architecture/` updated.

## Required output format

Use the router's **Capability Documentation Format** for each capability, plus
the implementation/review format for code changes.

## Testing expectations

- Unit tests for capability checks per role.
- Widget tests that destructive actions are hidden/blocked for non-admin.
- Privacy/no-attribution check confirms roles never reveal attribution.

## Phase-gate impact

A phase touching membership/permissions cannot pass its gate without a documented
capability matrix and passing authorization tests.

# .skill/14-security-privacy-audit-guard.md

## Purpose

Protect user data and prepare the app for production-grade privacy and security,
while keeping audit metadata internal and never blame-facing.

## When to use

- Auth/session, secure storage, app/biometric lock, data export/delete, receipt
  image handling, privacy policy readiness, any sensitive data.

## Rules to enforce

1. **Secure authentication & session handling**; tokens in
   `flutter_secure_storage`/Keychain/Keystore — never in plain prefs or logs.
2. **Secure storage** for sensitive data; consider encryption-at-rest for the
   local DB and receipt images.
3. **App lock / biometric lock** if applicable; calm lock/unlock feedback motion
   (guard 23).
4. **Data export** (machine-readable, household-level) and **data delete request**
   support; deletion removes receipt images too.
5. **Audit metadata is internal only.** createdBy/updatedBy/device/timestamps may
   exist for integrity and sync, but **never** render as blame/attribution UI
   (guard 02).
6. **Secure file/receipt handling:** app-private storage, no world-readable paths,
   prefer on-device OCR; document anything that leaves the device.
7. **No sensitive data in logs/crash reports** (scrub PII, tokens, amounts where
   not needed).
8. Privacy policy + terms readiness tracked for release (guard 19).
9. Authorization enforced server-side/domain-side, not just UI (guard 03).

## Files or areas usually affected

- `core/storage/`, `core/config/`, `services/audit/`
- `features/settings/` (privacy, export, delete, lock)
- `features/receipts/`, `core/network/`
- `docs/architecture/` privacy + security notes

## Common mistakes to prevent

- Tokens/PII in shared_preferences or logs.
- Surfacing audit fields as "who did this".
- Receipt images in public/shared storage.
- Export/delete that misses receipt images.
- Sending images to third parties without documented consent.
- Trusting client-only authorization.

## Required review checklist

- [ ] Secrets in secure storage; none in logs.
- [ ] Sensitive data encrypted-at-rest where required.
- [ ] Export + delete cover all data incl. images.
- [ ] Audit metadata internal only; no blame UI.
- [ ] Receipts stored privately; external transfer documented + consented.
- [ ] App/biometric lock works; calm feedback.

## Required output format

Router review/implementation format + Capability Documentation Format for
privacy/security capabilities; include a "What data leaves the device" note.

## Testing expectations

- Tests that secrets are not in plain storage/logs.
- Export/delete completeness tests (incl. images).
- No-attribution audit (audit fields never rendered).
- Security review + dependency scan in Phase 9/12.

## Phase-gate impact

Security phase fails if secrets leak, export/delete is incomplete, audit metadata
is surfaced, or receipts are insecurely stored.

# .skill/19-release-deployment-production-readiness-guard.md

## Purpose

Ensure the app is genuinely production-ready before release: builds, signing,
environments, monitoring, store readiness, privacy/legal, and rollback.

## When to use

- Release preparation, build configuration, store submission, monitoring setup,
  final production checklist.

## Rules to enforce

1. **Environment separation:** dev / staging / prod configs via
   `core/config/`; no hardcoded secrets; secrets injected at build/runtime.
2. **Build signing:** Android keystore + iOS signing configured and documented;
   keys stored securely (not in repo).
3. **Monitoring:** error monitoring, crash reporting, performance monitoring
   integrated (PII-scrubbed, guard 14).
4. **Animation performance validation** on real low/mid devices (guard 23): 60fps
   target, no jank on critical flows.
5. **Secure storage** verified for tokens/sensitive data (guard 14).
6. **Backup/recovery** strategy for local + remote data documented.
7. **Store readiness:** App Store + Play Store metadata, screenshots, privacy
   nutrition labels / data-safety form, permissions justified (camera for
   receipts, etc.).
8. **Privacy policy + terms of use** published; data export/delete process live
   (guard 14).
9. **Release process + rollback plan** documented; versioning + release notes.
10. **Dependency scanning** + license review; remove unused/heavy deps.
11. No animation package shipped without prior justification (guard 23).

## Files or areas usually affected

- `core/config/`, build configs (Gradle, iOS), CI/CD
- `docs/` release + privacy + legal
- monitoring integration code

## Common mistakes to prevent

- Secrets in repo or logs.
- Missing data-safety/privacy labels.
- Unjustified permissions.
- No rollback plan.
- Shipping without performance validation on real devices.
- Heavy/unused dependencies.

## Required review checklist

- [ ] Env separation + secret injection.
- [ ] Signing configured + documented.
- [ ] Monitoring (error/crash/perf), PII-scrubbed.
- [ ] Animation perf validated on real devices.
- [ ] Backup/recovery documented.
- [ ] Store metadata + privacy labels + justified permissions.
- [ ] Privacy policy + terms + export/delete live.
- [ ] Release notes + rollback plan.
- [ ] Dependency scan + license review.

## Required output format

Router review/implementation format; include a "Production checklist status"
summary with status labels.

## Testing expectations

- Release build tested on emulator + real device.
- Smoke test of critical flows on the signed build.
- Monitoring verified to receive events.

## Phase-gate impact

Release phase (12) cannot complete until every checklist item is satisfied and
the release build passes on real devices.

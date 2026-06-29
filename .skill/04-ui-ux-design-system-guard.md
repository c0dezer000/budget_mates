# .skill/04-ui-ux-design-system-guard.md

## Purpose

Enforce a single, calm, trustworthy, modern visual language across the app via
centralized design tokens and approved component patterns. Keep visual fidelity
aligned with the approved UI/UX direction and the exported HTML reference, while
keeping Flutter implementation clean.

## When to use

- Any screen, widget, or component with visual styling.
- Any new color, type, spacing, radius, shadow, or status treatment.
- Any empty/loading/error/offline state.
- Onboarding, dashboard, money, debt, savings, receipts, settings UI.

> **Exact tokens captured from the exported HTML reference are in
> `docs/ui-ux/design-reference-capture.md`.** Use those exact hex values and the
> Figtree font — the lists below are the semantic mapping. The HTML reference's
> "React Native" implementation notes must be **translated** to Flutter, never
> copied (see that doc's conflict note and `.skill/01`).

## Rules to enforce

### Color tokens (semantic, not raw hex in widgets) — exact values in capture doc
- **Canvas:** warm cream / off-white (`#FBF8F3`).
- **Surface / cream groups:** `#ECE6DC`, `#EFE9E0`, `#EDE7DD`, `#F6F1EA`; border `#E7DFD3`.
- **Primary:** soft violet (`#5E54C9`; pressed `#4F45B5`; dark `#A99CF5`).
- **Accent:** coral (`#E8825B`).
- **Positive/Trust:** sage (`#3F9C7C` / `#2E7D62`).
- **Due-soon:** amber (`#C98A2E` / `#A9741F`).
- **Overdue/Error:** clay (`#C25744` / `#B24634`) — calm, not panic-red.
- **Selected state:** lavender (`#ECEAFB`, `#E4E0FA`, `#D8D2F4`).
- **Text:** primary `#221E26`, secondary `#43404A`, tertiary `#6B6470`, muted `#9A9298`.

### Typography tokens
- **Font: Figtree**; icons: **Material Symbols Rounded**.
- Scale: Display / Title / Body / Caption (see capture doc).
- **Money always uses tabular figures** (`FontFeature.tabularFigures()`).

### Spacing / radius / shadow tokens
- 4px spacing system (4/8/12/16/20/24/32…).
- Rounded cards and buttons via radius tokens.
- Soft, low shadows via elevation tokens.

### Layout & interaction
- Minimum 44px touch targets.
- One clear primary action per screen.
- Bottom sheets for Add flows.
- Status communicated with **icon + label + color** (never color alone).
- Friendly empty / loading / error / offline states everywhere data loads.
- Responsive from small phones to tablets; SafeArea respected; keyboard-safe
  forms.

### Calm & accessible
- No panic-red dashboards; supportive copy.
- WCAG-aware contrast; semantic labels for screen readers.
- Respect reduced-motion (coordinate with `23-animation-and-motion-ux-guard.md`).
- **Dark mode is designed, not just "ready":** the HTML reference includes a full
  dark palette (`#17141B`/`#1b181f`/`#221E2A`/`#2A2630`/`#332E3C`, text `#F2EFF5`,
  primary `#A99CF5`). Define both light + dark themes as `ThemeExtension`s.

### Token enforcement
- No hardcoded colors, font sizes, radii, or shadows in widgets when a token
  exists. Pull from theme/token layer (see
  `21-flutter-tailwind-like-styling-guard.md`).

## Files or areas usually affected

- `app/theme/`, `app/constants/`, `app/motion/`
- `shared/styles/`, `shared/widgets/`, `shared/components/`, `shared/status/`,
  `shared/formatters/`
- All `features/**/presentation/`
- `docs/ui-ux/`

## Common mistakes to prevent

- Hardcoded `Color(0xFF...)`, `fontSize: 14`, `BorderRadius.circular(12)` in
  feature widgets.
- Color-only status (fails accessibility).
- Multiple primary buttons competing on one screen.
- Money without tabular figures (jittery alignment).
- Missing empty/loading/error/offline states.
- Panic-red error treatments.

## Required review checklist

- [ ] All styling pulled from tokens; no stray literals.
- [ ] Status uses icon + label + color.
- [ ] Money uses tabular figures + centralized formatter.
- [ ] One primary action per screen; Add flows use bottom sheets.
- [ ] Empty/loading/error/offline states present and calm.
- [ ] 44px touch targets; SafeArea; keyboard-safe; responsive.
- [ ] Contrast + semantic labels acceptable.
- [ ] Visual direction matches mockups/HTML reference.

## Required output format

Router implementation/review format. Include a "Token usage" note listing which
tokens were used and confirming no hardcoded styling was introduced.

## Testing expectations

- Widget tests for design-system components (render, variants, states).
- Golden tests recommended for key components once stabilized.
- Accessibility checks (contrast, semantics) in Phase 11.

## Phase-gate impact

A phase fails its gate if screens use hardcoded styling instead of tokens, miss
required data states, or diverge from the approved visual direction.

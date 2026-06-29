# .skill/21-flutter-tailwind-like-styling-guard.md

## Purpose

Enable a modern, utility-first ("Tailwind-like") styling ergonomics in Flutter
**without** sacrificing a centralized design system. Utilities are convenience
wrappers over approved tokens — never a backdoor for one-off styling.

## Recommended approach (decision)

**Use a token-backed, in-house utility layer built on `ThemeExtension` — do not
add a third-party "Tailwind for Flutter" package.**

Rationale / tradeoffs:
- **Why not a package:** existing Flutter "tailwind" packages encourage string
  class soup, drift from your tokens, add dependency risk, and fight Flutter's
  type-safe theming. They also make accessibility/contrast harder to guarantee.
- **Why ThemeExtension + utilities:** tokens live in one typed place
  (`AppColors`, `AppSpacing`, `AppRadii`, `AppShadows`, `AppTypography`,
  `AppMotion`), are theme-aware (dark-mode-ready), compile-checked, and testable.
- **Utility ergonomics:** provide small, token-only helpers, e.g.
  - context extensions: `context.colors.primary`, `context.space.md`,
    `context.radii.lg`
  - widget extensions: `child.paddingAll(AppSpacing.md)`, `child.rounded(AppRadii.lg)`
  - these accept **only token values**, not arbitrary numbers/hex.
- **Tradeoff:** slightly more upfront setup than importing a package; mitigated by
  doing it once in Phase 0/1 and reusing everywhere.

This keeps "utility-first speed" while the design system stays the single source
of truth. Finalize and document this in Phase 0/1 before broad UI work.

## When to use

- Any styling of any widget; any new token or utility helper.

## Rules to enforce

1. **Utilities use approved tokens only.** No raw hex, no magic numbers for
   spacing/radius/size in utilities or widgets.
2. **No random one-off colors or spacing.** If a needed value isn't a token,
   propose adding a token (with design approval) — don't inline it.
3. **No repeated long styling blocks** across widgets — extract a reusable styled
   component (guard 22) on repetition.
4. Consistent styling for buttons, inputs, cards, badges, sheets via shared
   components.
5. Document **how to style a new widget** (use tokens/utilities, check for an
   existing styled component first).
6. Accessibility/contrast compliance maintained; dark-mode readiness preserved
   (tokens defined per theme).
7. **Check existing reusable styled widgets before creating a new one**
   (guard 18/22).

## Files or areas usually affected

- `app/theme/`, `shared/styles/`, `shared/widgets/`, `shared/components/`
- `app/motion/` (motion tokens consumed by utilities)

## Common mistakes to prevent

- Hardcoded `Color(0xFF…)`, `EdgeInsets.all(13)`, `fontSize: 15`.
- Copy-pasted decoration blocks.
- Adding a tailwind package "for speed".
- One-off values bypassing tokens.

## Required review checklist

- [ ] Only token values used (no literals).
- [ ] No duplicated styling blocks; reused components instead.
- [ ] New needed value added as a token (approved), not inlined.
- [ ] Buttons/inputs/cards/badges/sheets styled consistently.
- [ ] Contrast + dark-mode readiness preserved.
- [ ] Existing styled widget checked before new one.

## Required output format

Router implementation/review format; include a "Tokens/utilities used" note.

## Testing expectations

- Widget tests for shared styled components.
- Lint/static checks (where feasible) flagging raw hex/magic numbers in
  presentation.

## Phase-gate impact

A phase fails if widgets bypass tokens, duplicate styling blocks appear, or an
unjustified styling package is added.

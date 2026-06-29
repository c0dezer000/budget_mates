# Design Tokens — Flutter Token Plan (Phase 0)

> The **Flutter token plan**: maps the exact values captured in
> `docs/ui-ux/design-reference-capture.md` (source-of-truth item #3) into the
> `ThemeExtension` token set the app will implement in Phase 1. This doc owns the
> token plan; the capture doc owns the raw values — do **not** introduce a second
> source of truth. Implements guards 04 + 21. **No Dart is written in Phase 0**;
> this specifies what Phase 1 will build.
>
> Rule: widgets read tokens; no raw hex / magic numbers in widgets (guard 21).

## Token classes (ThemeExtensions, defined Phase 1)

`AppColors` · `AppSpacing` · `AppRadii` · `AppShadows` · `AppTypography` ·
`AppMotion` (motion tokens live in `motion-tokens.md`). Both **light and dark**
are first-class — dark mode is designed, not "ready" (guard 04).

---

## AppColors — semantic → hex

Names are **semantic**; widgets reference the semantic name, never the hex.

### Light theme (default)

| Semantic token | Hex | Source role |
|---|---|---|
| `canvas` | `#FBF8F3` | app background |
| `surface` | `#EFE9E0` | card/surface (cream group: `#ECE6DC`/`#EDE7DD`/`#F6F1EA`) |
| `surfaceBorder` | `#E7DFD3` | hairline card border |
| `divider` | `#EBE4DA` | dividers (also `#E0D8CC`) |
| `primary` | `#5E54C9` | brand violet |
| `primaryPressed` | `#4F45B5` | pressed / on-lavender text |
| `primaryTint` | `#ECEAFB` | selected / info surface (also `#E4E0FA`/`#D8D2F4`) |
| `accent` | `#E8825B` | coral accent / income highlight |
| `accentSurface` | `#FBEBE2` | coral/clay soft bg |
| `positive` | `#3F9C7C` | sage trust/positive (strong `#2E7D62`) |
| `positiveSurface` | `#E6F2EC` | positive surface (also `#BFE0D0`) |
| `dueSoon` | `#C98A2E` | amber due-soon (strong `#A9741F`/`#7A5713`) |
| `dueSoonSurface` | `#FDF1DC` | due-soon surface (also `#F1DEB4`) |
| `error` | `#C25744` | clay overdue/error — **calm, not panic-red** (strong `#B24634`) |
| `errorSurface` | `#FBEBE2` | error soft bg |
| `textPrimary` | `#221E26` | near-black warm |
| `textSecondary` | `#43404A` | |
| `textTertiary` | `#6B6470` | |
| `textMuted` | `#9A9298` | placeholder/muted |
| `disabled` | `#B7B0B8` | (also `#B6AFC0`) |

### Dark theme

| Semantic token | Hex |
|---|---|
| `canvas` | `#17141B` |
| `surface` | `#221E2A` (also `#1b181f`/`#2A2630`/`#332E3C`) |
| `primary` | `#A99CF5` (violet lightened) |
| `primaryTint` | `#E4E0FA` |
| `textPrimary` | `#F2EFF5` |
| `textSecondary` | `#B6AFC0` |

> Status families (expense/debt-type/money-flow/sync) reuse the tokens above — see
> the badge table in the capture doc. Status is always **icon + label + color**,
> never color alone (guard 04).

---

## AppSpacing — 4px base

| Token | px |
|---|---|
| `xs` | 4 |
| `sm` | 8 |
| `md` | 12 |
| `lg` | 16 |
| `xl` | 20 |
| `xxl` | 24 |
| `xxxl` | 32 |

Min touch target: **44px** for all interactive elements (guard 04).

## AppRadii

| Token | px | Use |
|---|---|---|
| `xs` | 10 | inner chips, small controls |
| `sm` | 12 | small cards/tiles |
| `md` | 14 | **buttons, inputs, fields** |
| `lg` | 16 | **cards** |
| `xl` | 18–20 | large/list cards |
| `sheet` | 22–32 | bottom-sheet top corners |
| `badge` | 99 | status/type badges, toggles |
| `pill` | 999 | chips, pills, segmented, FAB |

## AppShadows (multi-layer → `List<BoxShadow>`)

| Token | Value (from capture doc) |
|---|---|
| `card` | `0 1px 2px rgba(34,30,38,.05)`, `0 10px 24px -14px rgba(34,30,38,.22)` |
| `cardRaised` | `0 8px 18px -6px rgba(34,30,38,.16)`, `0 24px 50px -18px rgba(34,30,38,.28)` |
| `primaryGlow` | `0 10px 18px -8px rgba(94,84,201,.7)` (rest `.6`) — the CTA signature |
| `focusRing` | `0 0 0 3px rgba(94,84,201,.12)` |
| `sheet` | `0 30px 55px -34px rgba(34,30,38,.5)` |

## AppTypography — Figtree

Font: **Figtree** (via `google_fonts`). Icons: **Material Symbols Rounded**.
Money/KPIs use **tabular figures** (`FontFeature.tabularFigures()`).

| Token | Size / Weight | Use |
|---|---|---|
| `display` | 34 / 700 | hero / screen titles (letter-spacing ≈ -0.03em) |
| `kpi` | 26 / 600 | dashboard KPI numbers (tabular) |
| `body` | 15 / 400 | default body |
| `label` | 13 / 500 | field labels / secondary |
| `micro` | 11 / 700 | badges, captions, eyebrow |

> In-screen sizes observed (54/31/25/22/19/17) map **into** this scale — do not add
> new tokens (capture doc).

---

## Component token bindings (for Phase 1 primitives)

- `AppButton`: primary = `primary` fill + white text + `primaryGlow`, radius `md`,
  height ≈ 52; secondary = `surface` + `surfaceBorder`, height ≈ 42; tertiary =
  ghost violet; destructive = `error`. One primary action per screen.
- `AppInput`/`CurrencyInput`: height ≈ 54, radius `md`, `surface` fill,
  `surfaceBorder`; focus = `primary` border + `focusRing`. Currency = tabular,
  minor-units backed.
- `StatusBadge`/`TypeBadge`: height ≈ 30, radius `badge`, `micro` label + leading
  icon, color family per the capture doc table.

## Enforcement

- No hardcoded `Color(0xFF…)`, `fontSize:`, `BorderRadius.circular(n)`, or shadow
  literals in widgets when a token exists (guards 04/21).
- A needed value that isn't a token → propose a token (design approval), never
  inline it.
- Contrast + dark-mode readiness preserved for every token pair.

## Context

The Flutter calculator currently assigns explicit colors to action, operator, and equals buttons, while digit buttons inherit the default `ElevatedButton` styling. The requested change only affects the visual treatment of digit buttons `0-9`; calculation state, input handling, and grid layout should remain stable.

## Goals / Non-Goals

**Goals:**
- Give each digit button a dynamic background color derived from the digit value and the active Material color scheme.
- Keep colors deterministic across rebuilds so the keypad does not flicker or change randomly.
- Preserve readable foreground text for every generated digit color.
- Keep existing semantic colors for non-digit buttons.

**Non-Goals:**
- Changing calculator arithmetic, input behavior, or button layout.
- Introducing external design dependencies or runtime configuration.
- Adding animation, randomization, or user-selected color themes.

## Decisions

- Compute digit colors through a helper instead of hardcoding ten unrelated constants.
  - Rationale: a helper keeps the styling rule centralized and makes widget tests easier to target.
  - Alternative considered: define a literal map for `0-9`; this is simple but less dynamic and does not naturally respond to theme changes.

- Base the helper on the current `ColorScheme` and digit value.
  - Rationale: tying the palette to the app theme makes the colors dynamic when theme settings change while remaining deterministic for the same theme.
  - Alternative considered: random colors on each build; this would satisfy “changing” color visually but creates unstable UI and poor testability.

- Choose foreground color from the generated background luminance.
  - Rationale: generated colors need contrast protection because some hues can be too light for white text or too dark for black text.
  - Alternative considered: keep all digit text white; this is simple but can reduce readability on lighter generated colors.

## Risks / Trade-offs

- Generated colors may look visually busy compared with a neutral keypad. -> Keep action/operator colors unchanged and constrain digit colors to theme-derived tones.
- Widget tests that assert exact colors can become brittle if the color formula changes. -> Prefer tests for digit-specific color assignment, non-digit preservation, and foreground contrast behavior.
- Theme-derived colors may vary between Material versions. -> Keep the helper local and deterministic so adjustments are isolated.

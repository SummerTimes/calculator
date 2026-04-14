## Why

The calculator currently renders digit buttons with the default button color, making the numeric keypad visually flat and harder to scan. Adding dynamic colors to the `0-9` buttons improves visual differentiation while keeping calculator behavior unchanged.

## What Changes

- Add dynamic background colors for digit buttons `0` through `9`.
- Keep non-digit buttons (`C`, backspace, operators, equals, decimal) on their existing semantic colors.
- Ensure digit button labels remain readable against their dynamic backgrounds.
- Do not change input, calculation, or layout behavior.

## Capabilities

### New Capabilities
- `calculator-dynamic-digit-button-colors`: Covers dynamic color assignment and contrast requirements for calculator digit buttons `0-9`.

### Modified Capabilities
- *None.*

## Impact

- Affects Flutter calculator button rendering in `calculator_app/lib/main.dart`.
- May require widget tests or focused UI assertions for digit color assignment and non-digit color preservation.
- No API, dependency, storage, or calculation logic changes are expected.

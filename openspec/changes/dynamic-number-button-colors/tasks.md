## 1. Digit Color Rules

- [ ] 1.1 Add a local helper that computes each digit button background from the digit value and active `ColorScheme`.
- [ ] 1.2 Add a local helper or rule that selects readable foreground color from the computed background.

## 2. Calculator Button Rendering

- [ ] 2.1 Update digit button rendering so labels `0` through `9` use computed background and foreground colors.
- [ ] 2.2 Preserve existing styling and handlers for `C`, backspace, operators, equals, and decimal buttons.
- [ ] 2.3 Confirm the button grid layout and calculator input behavior are unchanged.

## 3. Verification

- [ ] 3.1 Add or update widget tests covering digit-specific dynamic colors and deterministic rebuild behavior.
- [ ] 3.2 Add or update widget tests confirming non-digit button styling remains unchanged.
- [ ] 3.3 Run Flutter tests for the calculator app.

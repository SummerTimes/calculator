# flutter-calculator-basic-ops Specification

## Purpose
Defines the Flutter calculator's core input, arithmetic, error handling, and clear/backspace behavior across supported platforms.

## Requirements
### Requirement: Calculator displays active input
The calculator display SHALL present the current numeric input or result using the latest committed calculation and SHALL prevent multiple leading zeros unless the value is zero.

#### Scenario: Entering multi-digit number
- **WHEN** the user taps `1`, `2`, `3` in sequence
- **THEN** the display shows `123` without intermediate separators

#### Scenario: Replacing zero
- **WHEN** the display reads `0` and the user taps `7`
- **THEN** the display SHALL update to `7`

### Requirement: Decimal input support
The calculator SHALL allow a single decimal separator per operand and prepend `0` when the decimal is the first input.

#### Scenario: First input decimal
- **WHEN** the user taps `.`
- **THEN** the display reads `0.` ready for fractional digits

#### Scenario: Reject multiple decimals
- **WHEN** the current operand already contains a decimal point and the user taps `.`
- **THEN** the calculator SHALL ignore the tap and retain the existing value

### Requirement: Four basic operations
The calculator SHALL execute addition, subtraction, multiplication, and division using the selected operator between two operands when the equals key is pressed or when a new operator is queued.

#### Scenario: Sequential operations
- **WHEN** the user enters `6`, taps `×`, enters `7`, and taps `=`
- **THEN** the display shows `42`

#### Scenario: Operator chaining
- **WHEN** the user enters `5`, taps `+`, enters `5`, taps `×`, enters `3`, and taps `=`
- **THEN** the calculator SHALL first compute `5 + 5 = 10`, store it as the first operand, then compute `10 × 3`, displaying `30`

### Requirement: Division by zero protection
The calculator SHALL block division by zero operations and present a user-visible error without altering the previous valid result.

#### Scenario: Attempt to divide by zero
- **WHEN** the user enters `8`, taps `÷`, enters `0`, and taps `=`
- **THEN** the calculator SHALL show an error notification and KEEP the display at `8`

### Requirement: Clear and backspace actions
The calculator SHALL provide a clear key that resets operands, operator, and display to `0`, and a backspace key that removes the last digit of the current operand or reverts to `0` when the final digit is deleted.

#### Scenario: Clear all state
- **WHEN** the user taps `C`
- **THEN** the display resets to `0` and pending operations are discarded

#### Scenario: Backspace single digit
- **WHEN** the display reads `78` and the user taps `⌫`
- **THEN** the display SHALL update to `7`

# calculator-dynamic-digit-button-colors Specification

## Purpose
Defines dynamic, theme-derived coloring and contrast requirements for calculator digit buttons while preserving existing non-digit button styling.

## Requirements
### Requirement: Digit buttons use dynamic colors
The calculator SHALL assign digit buttons `0` through `9` background colors that are computed from the digit value and the active app color scheme, rather than relying on the default button background.

#### Scenario: Digits receive computed backgrounds
- **WHEN** the calculator renders buttons `0` through `9`
- **THEN** each digit button SHALL use a computed background color based on its digit value and the current color scheme

#### Scenario: Dynamic colors remain deterministic
- **WHEN** the calculator rebuilds without a color scheme change
- **THEN** each digit button SHALL keep the same computed background color it had before the rebuild

#### Scenario: Theme changes update digit colors
- **WHEN** the active app color scheme changes
- **THEN** digit button background colors SHALL be recomputed from the new color scheme

### Requirement: Digit labels remain readable
The calculator SHALL choose digit button foreground colors that maintain readable contrast against each computed digit background.

#### Scenario: Foreground contrasts with computed background
- **WHEN** a digit button background color is computed
- **THEN** the digit label foreground color SHALL be selected based on that background so the label remains readable

### Requirement: Non-digit button colors are preserved
The calculator SHALL keep existing semantic color assignments for non-digit buttons when digit button dynamic colors are introduced.

#### Scenario: Operators keep their semantic color
- **WHEN** the calculator renders operator buttons `+`, `−`, `×`, and `÷`
- **THEN** those buttons SHALL retain their existing operator background styling

#### Scenario: Action buttons keep their semantic colors
- **WHEN** the calculator renders `C`, backspace, `=`, and decimal buttons
- **THEN** those buttons SHALL retain their existing non-digit background behavior

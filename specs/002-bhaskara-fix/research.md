# Research: Bhaskara Fix

## Objective
Determine the best architectural approach to allow "natural equation input" (e.g. `2x² + 3x - 5`) within the existing `CalculatorEngine` which currently operates as a traditional sequential calculator (operand -> operator -> operand -> evaluate).

## Technical Unknowns & Clarifications

### 1. How to allow algebraic string input in a numeric calculator?
*   **Context**: The `CalculatorEngine.onOperationPressed` currently sets a `pendingOperation` and expects the next number to clear the display. For an equation like `2x² + 3x - 5`, the `+` and `-` operators must NOT trigger mathematical evaluation, but rather append to the visual string.
*   **Alternatives**:
    1.  **Intercept all inputs**: Create a separate `EquationEngine` or heavily modify `CalculatorEngine` to have an `isEquationMode` flag. When `x²` or `x` is pressed, switch to `isEquationMode = true`. In this mode, operators (`+`, `-`) append to the string instead of evaluating.
    2.  **Special Operation Modifiers**: Treat `x²` and `x` as operations that immediately transform the current accumulator/display, but this doesn't match the requested UX.
*   **Decision**: **Alternative 1 (Equation Mode Flag)**. Add an `isEquationMode` boolean to `CalculatorState`. When the user presses the new `x²` or `x` buttons (which will call a new `engine.addVariable(String varName)` method), the engine toggles `isEquationMode` to true. While true, `addDigit` and `onOperationPressed` simply append their symbol to the `display` string. When `=` is pressed, the engine checks if `isEquationMode` is true. If so, it passes the string to a parser, extracts the coefficients, and calls `BhaskaraOperation`.
*   **Rationale**: This preserves the classic calculator functionality while seamlessly supporting the new algebraic UX without requiring a separate "mode switch" button (it's implicit).

### 2. How to extract A, B, and C from a string expression?
*   **Context**: We need to parse strings like `-x² + 5x - 6`, `2x² - 4`, `x² + x`.
*   **Alternatives**:
    1.  **Regex Parsing**: Use regular expressions to find terms matching `ax²`, `bx`, and `c`.
    2.  **Tokenization**: Write a lexer/parser for algebraic expressions.
*   **Decision**: **Alternative 1 (Regex Parsing)**. We will create a `BhaskaraParser` utility with robust regex to extract coefficients.
    *   Find `x²` term: Look for optional sign, optional digits, followed by `x²`. (Handle empty implicit `1` or `-1`).
    *   Find `x` term: Look for optional sign, optional digits, followed by `x` (not `x²`).
    *   Find constant term: Look for optional sign, digits not followed by `x`.
*   **Rationale**: Regex is entirely sufficient for this constrained subset of algebra (quadratic equations in standard form).

### 3. How to display the A, B, C coefficients?
*   **Context**: The spec requires showing "A=?, B=?, C=?" when the equation is identified.
*   **Decision**: The `BhaskaraOperation(List<double> operands)` already outputs a String. We will modify `BhaskaraOperation.execute` to prepend the extracted coefficients to its output string.
    *   Example Output: `A=2, B=3, C=-5\n\nx1=1, x2=-2.5`
*   **Rationale**: This fulfills the requirement without needing new UI elements in the calculator screen, utilizing the `dynamic` return type we established in version 001.

# Data Model: Bhaskara Fix

## New Classes & Structures

### `QuadraticEquation` (Data Class / Utility)
A specialized entity or utility responsible for encapsulating the parsed state of an equation string.

**Purpose**: Takes a raw `String` input from the calculator display, applies regular expression parsing rules, and extracts the coefficients `a`, `b`, and `c`.

**Attributes (Internal State)**:
- `rawExpression` (String): The original string (e.g., `-x² + 5x - 6`).
- `a` (double): The coefficient of `x²`. Defaults to 1 if `x²` exists without a number, -1 if `-x²`.
- `b` (double): The coefficient of `x`. Defaults to 1 or -1 similarly. 0 if no `x` term exists.
- `c` (double): The constant term. 0 if no constant exists.
- `isValid` (bool): True if the string successfully matches the expected structure of a quadratic equation.

**Operations**:
- `parse(String input) -> QuadraticEquation`: Static factory method or constructor that applies the parsing logic.

## Modified Classes

### `CalculatorState`
- **Added**: `isEquationMode` (bool) - Indicates the user has input variables like `x²` or `x`. When true, the engine defers numeric parsing and operation execution, choosing instead to append characters to the string buffer.

### `CalculatorEngine`
- **Added**: Logic to handle implicit string concatenation when `isEquationMode` is true. `addVariable(String var)` sets this mode. `onEqualsPressed` delegates to `BhaskaraOperation` if the mode is active.

### `BhaskaraOperation`
- **Modified**: The unified `execute` method signature `dynamic execute(List<double> operands)` will be used. The `CalculatorEngine` will parse the string via `QuadraticEquation`, extract `[a, b, c]`, and pass them to the operation. The operation's internal logic remains unchanged, but its returned string will be updated to display the extracted coefficients.

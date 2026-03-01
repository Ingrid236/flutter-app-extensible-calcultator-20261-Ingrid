# Data Model: Bhaskara Equation Solver

## Core Entities

### 1. `CalculatorState` (Modified)
To natively support n-ary operations (like Bhaskara which requires 3 inputs) without breaking unary and binary operations, we extend the state slightly:
- `display` (String): Current screen value.
- `accumulator` (double?): Maintained for backwards compatibility and binary operations.
- **NEW**: `secondaryOperands` (List<double>): A list to store additional operands for operations requiring >2 arguments.
- `pendingOperation` (Operation?): The currently executing mathematical operation.
- `isNewNumber` (bool): Flag indicating if typing starts a new number.

### 2. `Operation` Interface (Modified)
- `int get argCount`: Now distinguishes between unary (0), binary (1), and n-ary (e.g., 2 for Bhaskara).
- `dynamic execute(double accumulator, [double? operand])`: **Return type changed** from `double` to `dynamic` to allow returning `String` results (like "x1=2, x2=1").

### 3. `BhaskaraOperation` (New)
- **Symbol**: 'Bhx'
- **Name**: 'Bhaskara'
- **argCount**: 2 (requires `accumulator` as `a`, `operand` as `b`, and handles the third input `c` via state extension or sequential entry).
- **Execution Logic**:
  - Validates `a != 0`.
  - Calculates Δ = b² - 4ac.
  - Returns:
    - `String`: "x1=..., x2=..." explicitly formatted if Δ > 0.
    - `String`: "x=..." if Δ = 0.
    - `String`: "não existem raízes reais" if Δ < 0.
    - `String`: "Error: a=0" if a = 0.

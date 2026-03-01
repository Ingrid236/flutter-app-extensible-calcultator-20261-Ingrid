# Phase 0: Research for Bhaskara Feature

## Technical Context Unknowns Resolved

### [NEEDS CLARIFICATION: How to input 3 sequential values (a, b, c) and return string results utilizing the existing calculator engine without rewriting the core architecture?]

**Analysis of Existing Architecture**:
- `calculator_engine.dart` uses a single `accumulator` (double?) and `pendingOperation` (Operation?).
- `Operation.execute` has the signature `double execute(double accumulator, [double? operand]);`.
- `Operation.argCount` distinguishes between `0` (unary) and non-zero (binary).
- Returns must be displayed. `Bhaskara` roots are typically two numbers, or a string ("não existem raízes reais"). Because `execute` returns `double`, we cannot naturally return text or multiple numbers without a type change.

**Options Evaluated**:

1. **Change `Operation.execute` return type to `dynamic` or `String`**:
   - *Pros*: Allows returning strings directly for custom formatting (e.g., "x1=2, x2=1").
   - *Cons*: Breaks strictly-typed `double` calculations elsewhere, but Dart handles `dynamic` well if we adapt `_formatResult`.
   
2. **Stateful `BhaskaraOperation`**:
   - Make `BhaskaraOperation` hold internal state (`double? a`, `double? b`).
   - When executed, if `a` and `b` are not set, it stores them and returns `NaN` or a dummy value, waiting for the next evaluation.
   - *Pros*: Doesn't require changing `CalculatorState` fields.
   - *Cons*: Stateful singletons/instances are a bad pattern. Operations should be stateless.

3. **Gently extend `CalculatorState` and `CalculatorEngine`**:
   - Modify `CalculatorState` to hold `List<double> operands` instead of just `accumulator`, but keeping `accumulator` for backward compatibility or refactoring it lightly.
   - Change `Operation` to `dynamic execute(List<double> operands)`.
   - *Pros*: Mathematically sound, supports N-arity operations cleanly.
   - *Cons*: Touches core state fields, might violate "Altere apenas o mínimo necessário".

4. **Minimal Extension (The Selected Approach)**:
   - **Decision on Return Type**: Modify `Operation.execute` to return `dynamic`. This is a minimal codebase change that strictly adheres to backwards compatibility (since standard math still returns `double`). We will also update `CalculatorEngine._calculate` and `_formatResult` to handle `dynamic`/`String` types.
   - **Decision on 3 Parameters**: 
     - We can modify `CalculatorEngine` to handle a `List<double> previousOperands` in `CalculatorState` if we want clean n-ary support.
     - However, the simplest way is to add an `inputs` queue or `List<double> operands` to `CalculatorState` alongside `accumulator`, and update `Operation.execute` to accept `List<double> operands`.
     - *Best minimal approach*: Replace `double? accumulator` with `List<double> operands = []` in `CalculatorState`. This allows supporting 1, 2, or 3 parameter operations elegantly.

**Decision**:
We will modify `Operation.execute` signature to accept a `List<double>` of operands and return `dynamic`. 
We will adapt `CalculatorState` to hold `List<double> operands` instead of `double? accumulator`.
We will modify `CalculatorEngine` to accumulate operands until `operands.length == operation.argCount`, at which point it calls `execute()`.

**Rationale**:
This provides generic n-ary operation support (solving the 3 parameter problem) and allows returning formatted strings (solving the two roots / no roots problem) while keeping the overall BLoC/ChangeNotifier logic unchanged and preserving function names.

## Next Steps
In Phase 1, we will map out the data model adjustments to `CalculatorState` and the API contract for `BhaskaraOperation`.

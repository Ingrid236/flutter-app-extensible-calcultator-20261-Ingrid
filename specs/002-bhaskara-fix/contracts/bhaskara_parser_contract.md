# API Contracts: Bhaskara Fix

## `QuadraticParser.parse`

**Description**: Parses a mathematical string representing a quadratic equation into its coefficients.

**Input**: 
- `expression` (String): The mathematical string, e.g., `"2x²-3x+5"`.

**Expected Behavior**:
- Identifies `a`, `b`, and `c` coefficients based on standard algebraic rules.
- Throws `FormatException` if the expression is completely malformed and cannot be interpreted as an equation.

**Contract Definition**:
```dart
class QuadraticCoefficients {
  final double a;
  final double b;
  final double c;
  
  QuadraticCoefficients(this.a, this.b, this.c);
}

class QuadraticParser {
  /// Parses [expression] and returns the coefficients.
  static QuadraticCoefficients parse(String expression);
}
```

## `BhaskaraOperation.execute` (Extension)

**Description**: The execution logic of the Bhaskara operation.

**Input**: 
- `operands` (List<double>): A list of exactly 3 doubles `[a, b, c]`.

**Expected Behavior**:
- Returns a `String` containing the identified coefficients formatted as `A={a}, B={b}, C={c}` followed by the calculation of the roots.

**Output Format**:
```
A=a, B=b, C=c

x1=..., x2=...
```
*(or equivalent error message if invalid)*

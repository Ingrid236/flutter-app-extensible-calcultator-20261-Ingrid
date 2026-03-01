# API Contract: BhaskaraOperation

As this is a locally executing logic class in Flutter, this contract defines the class interface and standard behavior rather than a network API.

## Interface Signature

```dart
class BhaskaraOperation implements Operation {
  @override
  String get symbol => 'Bhx';

  @override
  String get name => 'Bhaskara (\u0394)';

  @override
  int get argCount => 2; // Requires a total of 3 inputs: accumulator + 2 additional

  @override
  dynamic execute(List<double> operands) {
    // Expected operands: [a, b, c]
  }
}
```

## Behavior Specifications

### 1. Valid Input (2 Real Roots)
- **Input**: `operands = [1, -3, 2]`
- **Calculation**: Δ = (-3)² - 4(1)(2) = 9 - 8 = 1
- **Return Value**: `"x1=2, x2=1"` (String)

### 2. Valid Input (1 Real Root)
- **Input**: `operands = [1, -2, 1]`
- **Calculation**: Δ = (-2)² - 4(1)(1) = 4 - 4 = 0
- **Return Value**: `"x=1"` (String)

### 3. Invalid Input (0 Real Roots)
- **Input**: `operands = [1, 1, 1]`
- **Calculation**: Δ = 1 - 4(1)(1) = -3
- **Return Value**: `"não existem raízes reais"` (String)

### 4. Invalid Input (Not Quadratic)
- **Input**: `operands = [0, 5, 2]`
- **Calculation**: a = 0
- **Return Value**: `"Erro: a=0 não é equação do 2º grau"` (String)

import '../domain/operation.dart';

class CalculatorState {
  final String display;
  final double? accumulator;
  final List<double> secondaryOperands;
  final Operation? pendingOperation;
  final bool isNewNumber;
  final bool isEquationMode;

  CalculatorState({
    required this.display,
    this.accumulator,
    this.secondaryOperands = const [],
    this.pendingOperation,
    this.isNewNumber = true,
    this.isEquationMode = false,
  });

  CalculatorState copyWith({
    String? display,
    double? accumulator,
    List<double>? secondaryOperands,
    Operation? pendingOperation,
    bool? isNewNumber,
    bool? isEquationMode,
  }) {
    return CalculatorState(
      display: display ?? this.display,
      accumulator: accumulator ?? this.accumulator,
      secondaryOperands: secondaryOperands ?? this.secondaryOperands,
      pendingOperation: pendingOperation ?? this.pendingOperation,
      isNewNumber: isNewNumber ?? this.isNewNumber,
      isEquationMode: isEquationMode ?? this.isEquationMode,
    );
  }

  factory CalculatorState.initial() {
    return CalculatorState(display: '0', secondaryOperands: const []);
  }
}

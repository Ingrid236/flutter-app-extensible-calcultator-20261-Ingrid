import 'dart:math' as math;
import '../operation.dart';
import '../calculator_exception.dart';

class SqrtOperation extends Operation {
  @override
  String get symbol => '√';
  @override
  String get name => 'Square Root';
  @override
  int get argCount => 0; // Unary operation

  @override
  dynamic execute(List<double> operands) {
    if (operands.isEmpty) return 0.0;
    if (operands[0] < 0)
      throw CalculatorException('Erro: Raiz de número negativo');
    return math.sqrt(operands[0]);
  }
}

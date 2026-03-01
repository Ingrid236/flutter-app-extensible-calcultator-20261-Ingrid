import '../operation.dart';

class DivisionOperation extends Operation {
  @override
  String get symbol => '÷';
  @override
  String get name => 'Division';
  @override
  int get argCount => 1;

  @override
  dynamic execute(List<double> operands) {
    if (operands.isEmpty) return 0.0;
    final divisor = operands.length > 1 ? operands[1] : 0;
    if (divisor == 0) throw Exception('Division by zero');
    return operands[0] / divisor;
  }
}

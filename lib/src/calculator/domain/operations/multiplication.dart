import '../operation.dart';

class MultiplicationOperation extends Operation {
  @override
  String get symbol => '×';
  @override
  String get name => 'Multiplication';
  @override
  int get argCount => 1;

  @override
  dynamic execute(List<double> operands) {
    if (operands.isEmpty) return 0.0;
    return operands[0] * (operands.length > 1 ? operands[1] : 0);
  }
}

import '../operation.dart';

class SubtractionOperation extends Operation {
  @override
  String get symbol => '-';
  @override
  String get name => 'Subtraction';
  @override
  int get argCount => 1;

  @override
  dynamic execute(List<double> operands) {
    if (operands.isEmpty) return 0.0;
    return operands[0] - (operands.length > 1 ? operands[1] : 0);
  }
}

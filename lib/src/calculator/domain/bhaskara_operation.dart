import 'dart:math' as math;
import 'package:first_app_ueg_20261/src/calculator/domain/operation.dart';
import '../utils/number_parser.dart';
import 'calculator_exception.dart';

class BhaskaraOperation extends Operation {
  @override
  String get symbol => 'Bhx';

  @override
  String get name => 'Bhaskara (\u0394)';

  @override
  int get argCount => 2; // Needs 3 operands total (a, b, c). `argCount` is number of extra inputs after accumulator.

  @override
  dynamic execute(List<double> operands) {
    if (operands.length < 3) {
      throw CalculatorException('Erro: faltam parâmetros');
    }

    final double a = operands[0];
    final double b = operands[1];
    final double c = operands[2];

    if (a == 0) {
      throw CalculatorException('Erro: a=0 não é equação do 2º grau');
    }

    final header =
        'A=${NumberParser.format(a)}, B=${NumberParser.format(b)}, C=${NumberParser.format(c)}\n\n';

    final double delta = math.pow(b, 2) - (4 * a * c);

    if (delta < 0) {
      throw CalculatorException('Erro: Não existem raízes reais (Δ < 0)');
    } else if (delta == 0) {
      final double x = -b / (2 * a);
      return '${header}x=${NumberParser.format(x)}';
    } else {
      final double x1 = (-b + math.sqrt(delta)) / (2 * a);
      final double x2 = (-b - math.sqrt(delta)) / (2 * a);
      return '${header}x1=${NumberParser.format(x1)}, x2=${NumberParser.format(x2)}';
    }
  }
}

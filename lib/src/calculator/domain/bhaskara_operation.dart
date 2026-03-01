import 'dart:math' as math;
import 'package:first_app_ueg_20261/src/calculator/domain/operation.dart';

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
      return 'Error: missing inputs';
    }

    final double a = operands[0];
    final double b = operands[1];
    final double c = operands[2];

    if (a == 0) {
      return 'Erro: a=0 não é equação do 2º grau';
    }

    final header = 'A=${_format(a)}, B=${_format(b)}, C=${_format(c)}\n\n';

    final double delta = math.pow(b, 2) - (4 * a * c);

    if (delta < 0) {
      return '${header}não existem raízes reais';
    } else if (delta == 0) {
      final double x = -b / (2 * a);
      return '${header}x=${_format(x)}';
    } else {
      final double x1 = (-b + math.sqrt(delta)) / (2 * a);
      final double x2 = (-b - math.sqrt(delta)) / (2 * a);
      return '${header}x1=${_format(x1)}, x2=${_format(x2)}';
    }
  }

  String _format(double value) {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(2).replaceAll(RegExp(r'([.]*0+)(?!.*\d)'), '');
  }
}

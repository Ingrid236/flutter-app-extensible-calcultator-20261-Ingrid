import 'package:flutter_test/flutter_test.dart';
import 'package:first_app_ueg_20261/src/calculator/domain/operation.dart';
import 'package:first_app_ueg_20261/src/calculator/logic/calculator_engine.dart';

class MockAdd extends Operation {
  @override
  String get symbol => '+';
  @override
  String get name => 'Add';
  @override
  int get argCount => 1;
  @override
  dynamic execute(List<double> operands) {
    if (operands.isEmpty) return 0.0;
    return operands[0] + (operands.length > 1 ? operands[1] : 0);
  }
}

void main() {
  group('CalculatorEngine Tests', () {
    late CalculatorEngine engine;

    setUp(() {
      engine = CalculatorEngine();
    });

    test('Initial state is 0', () {
      expect(engine.state.display, '0');
    });

    test('Add digits updates display', () {
      engine.addString('1');
      engine.addString('2');
      expect(engine.state.display, '12');
    });

    test('Basic addition logic', () {
      engine.addString('5');
      engine.onOperationPressed(MockAdd());
      engine.addString('3');
      engine.onEqualsPressed();
      expect(engine.state.display, '8');
    });

    test('Clear resets state', () {
      engine.addString('5');
      engine.onClearPressed();
      expect(engine.state.display, '0');
    });

    test('Equation Mode: addVariable sets mode and appends string', () {
      engine.addString('2');
      engine.addVariable('x²');
      expect(engine.state.display, '2x²');
      expect(engine.state.isEquationMode, isTrue);
    });

    test('Equation Mode: operators append symbols instead of calculating', () {
      engine.addString('3');
      engine.addVariable('x');
      engine.onOperationPressed(MockAdd());
      engine.addString('5');
      expect(engine.state.display, '3x+5');
      expect(engine.state.accumulator, isNull); // Should not try to evaluate
    });
  });
}

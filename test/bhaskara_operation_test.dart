import 'package:flutter_test/flutter_test.dart';
import 'package:first_app_ueg_20261/src/calculator/domain/bhaskara_operation.dart';
import 'package:first_app_ueg_20261/src/calculator/domain/calculator_exception.dart';

void main() {
  group('BhaskaraOperation Tests', () {
    late BhaskaraOperation operation;

    setUp(() {
      operation = BhaskaraOperation();
    });

    test('Should return roots correctly when Delta > 0', () {
      final result = operation.execute([1, -3, 2]);
      expect(result, 'A=1, B=-3, C=2\n\nx1=2, x2=1');
    });

    test('Should return single root when Delta == 0', () {
      final result = operation.execute([1, -2, 1]);
      expect(result, 'A=1, B=-2, C=1\n\nx=1');
    });

    test('Should return error message when Delta < 0', () {
      expect(
        () => operation.execute([1, 1, 1]),
        throwsA(isA<CalculatorException>()),
      );
    });

    test('Should return an error message when a = 0', () {
      expect(
        () => operation.execute([0, 5, 2]),
        throwsA(isA<CalculatorException>()),
      );
    });
  });
}

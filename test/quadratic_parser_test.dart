import 'package:flutter_test/flutter_test.dart';
import 'package:first_app_ueg_20261/src/calculator/domain/quadratic_parser.dart';

void main() {
  group('QuadraticParser Tests', () {
    test('T008: Explicit positive/negative extraction (2x²-3x+5)', () {
      final result = QuadraticParser.parse('2x²-3x+5');
      expect(result.a, 2.0);
      expect(result.b, -3.0);
      expect(result.c, 5.0);
    });

    test('T009: Implicit 1 or -1 extraction (x²-x+1)', () {
      final result = QuadraticParser.parse('x²-x+1');
      expect(result.a, 1.0);
      expect(result.b, -1.0);
      expect(result.c, 1.0);
    });

    test('T010: Missing terms extraction (2x²-4)', () {
      final result = QuadraticParser.parse('2x²-4');
      expect(result.a, 2.0);
      expect(result.b, 0.0);
      expect(result.c, -4.0);

      final result2 = QuadraticParser.parse('x²');
      expect(result2.a, 1.0);
      expect(result2.b, 0.0);
      expect(result2.c, 0.0);

      final result3 = QuadraticParser.parse('-x²+3x');
      expect(result3.a, -1.0);
      expect(result3.b, 3.0);
      expect(result3.c, 0.0);
    });

    test('Invalid formulas throw FormatException', () {
      expect(() => QuadraticParser.parse('hello world'), throwsFormatException);
      expect(
        () => QuadraticParser.parse('5'),
        throwsFormatException,
      ); // Must have x²
      expect(
        () => QuadraticParser.parse('x+5'),
        throwsFormatException,
      ); // Must have x²
    });
  });
}

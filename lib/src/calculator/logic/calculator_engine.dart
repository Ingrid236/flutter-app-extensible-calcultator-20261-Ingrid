import 'package:flutter/foundation.dart';
import 'package:first_app_ueg_20261/src/calculator/domain/operation.dart';
import 'package:first_app_ueg_20261/src/calculator/domain/bhaskara_operation.dart';
import 'package:first_app_ueg_20261/src/calculator/domain/quadratic_parser.dart';
import 'calculator_state.dart';

class CalculatorEngine extends ChangeNotifier {
  CalculatorState _state = CalculatorState.initial();

  CalculatorState get state => _state;

  void addDigit(int digit) {
    String newDisplay;
    if (_state.isNewNumber || _state.display == '0') {
      newDisplay = digit.toString();
    } else {
      newDisplay = _state.display + digit.toString();
    }

    _state = _state.copyWith(display: newDisplay, isNewNumber: false);
    notifyListeners();
  }

  void addVariable(String varName) {
    String newDisplay;
    if (_state.isNewNumber || _state.display == '0') {
      newDisplay = varName;
    } else {
      newDisplay = _state.display + varName;
    }

    _state = _state.copyWith(
      display: newDisplay,
      isNewNumber: false,
      isEquationMode: true,
    );
    notifyListeners();
  }

  void onOperationPressed(Operation operation) {
    if (_state.isEquationMode) {
      if (operation.symbol == '+' ||
          operation.symbol == '-' ||
          operation.symbol == '×' ||
          operation.symbol == '÷') {
        // In equation mode, operators are just concatenated
        String displayChar = operation.symbol;
        if (operation.symbol == '×') displayChar = '*';
        if (operation.symbol == '÷') displayChar = '/';

        _state = _state.copyWith(
          display: _state.display + displayChar,
          isNewNumber: false,
        );
        notifyListeners();
      }
      // If equation mode is on, we don't process standard calculators operations eagerly.
      return;
    }

    if (operation.argCount == 0) {
      // Unary operation like sqrt or square
      final current = double.tryParse(_state.display) ?? 0;
      final result = operation.execute([current]);
      _state = _state.copyWith(
        display: _formatResult(result),
        isNewNumber: true,
      );
    } else {
      // Binary or N-ary operation
      if (_state.pendingOperation != null && !_state.isNewNumber) {
        // We already have a pending operation and user pressed another operation.
        // We might need to calculate the intermediate result if we have enough operands.
        if (_state.pendingOperation!.argCount == 1) {
          _calculate();
        } else if (_state.pendingOperation!.argCount > 1) {
          // For operations that require more than 1 additional operand,
          // pressing an operation button might mean "next argument" or similar,
          // but typically standard calculators don't chain n-ary operations directly.
          // We'll accumulate the input.
          final current = double.tryParse(_state.display) ?? 0;
          final newSecondaries = List<double>.from(_state.secondaryOperands)
            ..add(current);

          if (newSecondaries.length == _state.pendingOperation!.argCount) {
            // We have enough operands, let's calculate
            _calculateWith(newSecondaries);
            return; // _calculateWith resets pendingOperation, so we stop here
          } else {
            // Just store it and wait for the next number
            _state = _state.copyWith(
              secondaryOperands: newSecondaries,
              isNewNumber: true,
            );
            notifyListeners();
            return;
          }
        }
      }

      _state = _state.copyWith(
        accumulator: double.tryParse(_state.display),
        secondaryOperands: const [],
        pendingOperation: operation,
        isNewNumber: true,
      );
    }
    notifyListeners();
  }

  void onEqualsPressed() {
    if (_state.isEquationMode) {
      try {
        final coeffs = QuadraticParser.parse(_state.display);
        final op = BhaskaraOperation();
        final result = op.execute([coeffs.a, coeffs.b, coeffs.c]);
        _state = _state.copyWith(
          display: _formatResult(result),
          isEquationMode: false,
          isNewNumber: true,
        );
      } catch (e) {
        _state = _state.copyWith(
          display: 'Error parsing equation',
          isEquationMode: false,
          isNewNumber: true,
        );
      }
      notifyListeners();
      return;
    }

    _calculate();
    _state = _state.copyWith(
      pendingOperation: null,
      accumulator: null,
      secondaryOperands: const [],
      isNewNumber: true,
    );
    notifyListeners();
  }

  void onClearPressed() {
    _state = CalculatorState.initial();
    notifyListeners();
  }

  void _calculateWith(List<double> existingSecondaries) {
    if (_state.pendingOperation == null || _state.accumulator == null) return;

    final operands = [_state.accumulator!, ...existingSecondaries];

    try {
      final result = _state.pendingOperation!.execute(operands);
      _state = _state.copyWith(display: _formatResult(result));
    } catch (e) {
      _state = _state.copyWith(display: 'Error');
    }
  }

  void _calculate() {
    if (_state.pendingOperation == null || _state.accumulator == null) return;

    final current = double.tryParse(_state.display) ?? 0;

    final newSecondaries = List<double>.from(_state.secondaryOperands);
    // Only add current to secondaries if we aren't already at max capacity
    // (though usually onEquals implies we use the current display as the final operand)
    newSecondaries.add(current);

    _calculateWith(newSecondaries);
  }

  String _formatResult(dynamic result) {
    if (result is String) return result;
    if (result is double) {
      if (result.isInfinite || result.isNaN) return 'Error';
      if (result == result.toInt()) {
        return result.toInt().toString();
      }
      return result.toString();
    }
    return 'Error';
  }
}

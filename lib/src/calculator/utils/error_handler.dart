import '../domain/calculator_exception.dart';

class ErrorHandler {
  static String handle(dynamic error) {
    if (error is CalculatorException) {
      return error.message;
    }
    return 'Erro Desconhecido';
  }
}

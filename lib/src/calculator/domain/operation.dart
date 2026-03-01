abstract class Operation {
  /// The symbol to display on the calculator button (e.g., '+', 'x', '√').
  String get symbol;

  /// A descriptive name for the operation.
  String get name;

  /// The number of additional operands required.
  /// 0 for unary operations like '√' or '±'.
  /// 1 for binary operations like '+' or 'x'.
  int get argCount;

  /// Executes the mathematical logic.
  /// [operands] are the accumulated values provided by the user.
  /// The length of [operands] matches `argCount + 1`.
  dynamic execute(List<double> operands);
}

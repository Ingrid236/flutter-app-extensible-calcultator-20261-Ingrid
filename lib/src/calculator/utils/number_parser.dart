class NumberParser {
  static double parse(String input) {
    if (input.isEmpty) return 0.0;
    final normalized = input.replaceAll(',', '.');
    return double.tryParse(normalized) ?? 0.0;
  }

  static String format(double value) {
    if (value.isInfinite || value.isNaN) return 'Error';

    if (value == value.toInt()) {
      return value.toInt().toString();
    }

    // Convert to string. Dart defaults to dot. We replace with comma.
    String text = value.toString();
    return text.replaceAll('.', ',');
  }

  static bool canAppendDecimal(String currentDisplay) {
    // Determine if the current display sequence can accept another decimal separator.
    // E.g., if there's no comma or dot inside the current number.
    // In our engine, display tracks the current number, except during equation mode where it aggregates.
    // We only call this when appending to the currently constructed number.
    return !currentDisplay.contains(',') && !currentDisplay.contains('.');
  }
}

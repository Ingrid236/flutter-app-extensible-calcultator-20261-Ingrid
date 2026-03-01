class QuadraticCoefficients {
  final double a;
  final double b;
  final double c;

  QuadraticCoefficients(this.a, this.b, this.c);
}

class QuadraticParser {
  /// Parses [expression] and returns the coefficients for ax² + bx + c.
  /// Throws FormatException if the expression cannot be parsed.
  static QuadraticCoefficients parse(String expression) {
    // Remove spaces
    final cleanExpr = expression.replaceAll(' ', '');

    // We strictly require an x² term for it to be a quadratic equation (a != 0)
    if (!cleanExpr.contains('x²')) {
      throw const FormatException(
        'Not a valid quadratic equation: missing x² term',
      );
    }

    // Advanced Regex breakdown:
    // ([-+]?\d*\.?\d*)x² : Captures the 'a' coefficient (optional sign, sequence of digits, optional decimal)
    // ([-+]?\d*\.?\d*)x  : Captures the 'b' coefficient
    // ([-+]?\d*\.?\d*)(?!x) : Captures the 'c' coefficient at the end (not followed by x or x²)

    // Simplest approach: iteratively extract the terms.
    double a = 0;
    double b = 0;
    double c = 0;

    // 1. Extract 'a'
    final aMatch = RegExp(r'^([-+]?\d*\.?\d*)x²').firstMatch(cleanExpr);
    if (aMatch != null) {
      final aStr = aMatch.group(1)!;
      a = _parseCoefficient(aStr);
    } else {
      throw const FormatException('Invalid or missing leading x² term');
    }

    // String without the a term for easier subsequent parsing
    final afterA = cleanExpr.substring(aMatch.end);

    // 2. Extract 'b'
    final bMatch = RegExp(r'^([-+]?\d*\.?\d*)x(?!²)').firstMatch(afterA);
    String afterB = afterA;
    if (bMatch != null) {
      final bStr = bMatch.group(1)!;
      b = _parseCoefficient(bStr);
      afterB = afterA.substring(bMatch.end);
    }

    // 3. Extract 'c'
    if (afterB.isNotEmpty) {
      final cMatch = RegExp(r'^([-+]?\d*\.?\d+)$').firstMatch(afterB);
      if (cMatch != null) {
        c = double.tryParse(cMatch.group(1)!) ?? 0;
      } else {
        throw FormatException(
          'Trailing invalid characters in expression: $afterB',
        );
      }
    }

    return QuadraticCoefficients(a, b, c);
  }

  static double _parseCoefficient(String str) {
    if (str.isEmpty || str == '+') return 1.0;
    if (str == '-') return -1.0;
    return double.tryParse(str) ?? 0.0;
  }
}

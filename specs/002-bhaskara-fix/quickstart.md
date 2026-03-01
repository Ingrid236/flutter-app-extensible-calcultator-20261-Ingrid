# Quickstart: Testing Bhaskara Fix

## Running Unit Tests

To verify the equation parsing and Bhaskara root calculation logic locally without running the app:

```bash
flutter test test/quadratic_parser_test.dart
flutter test test/bhaskara_operation_test.dart
```

These command will utilize the newly designed robust tests testing various string permutations like `-x²`, `x² + x`, `2x² - 5`, etc.

## Running the Application

To test the natural input UI:

1. Launch the application:
   ```bash
   flutter run
   ```
2. Click the numbers and variables sequentially to form your equation.
   - Example click sequence: `[2] [x²] [-] [3] [x] [+] [5]`
3. Verify the screen displays `2x²-3x+5`.
4. Press the `+` or `=` button while in this mode.
5. Verify the screen updates to demonstrate the isolated coefficients: `A=2, B=-3, C=5` followed by the result (Delta < 0).

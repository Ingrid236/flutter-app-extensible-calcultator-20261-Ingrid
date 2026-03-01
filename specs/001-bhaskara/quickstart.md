# Quickstart: Testing the Bhaskara Operation

## Local Testing

Once implemented, the `CalculatorEngine` will handle operations with `argCount = 2`. The UI must be used as follows:

1. Launch the application:
   ```bash
   flutter run -d chrome
   ```
2. In the calculator UI, input the `A` value (e.g., `1`).
3. Press `Bhx`.
4. Input the `B` value (e.g., `-3`).
5. Press `Enter` or `=`. The UI should prompt for the third value or wait for the next input seamlessly.
6. Input the `C` value (e.g., `2`).
7. Press `=` to execute.
   - The display should read `x1=2, x2=1`.

## Unit Tests

Run the newly implemented tests in `test/bhaskara_operation_test.dart`:

```bash
flutter test test/bhaskara_operation_test.dart
```

This ensures the mathematical bounds (-Δ, Δ=0, a=0) operate cleanly without needing an emulator.

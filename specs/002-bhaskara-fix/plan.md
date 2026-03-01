# Implementation Plan: Bhaskara Fix

**Branch**: `002-bhaskara-fix` | **Date**: 2026-02-28 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/002-bhaskara-fix/spec.md`

## Summary

This feature resolves UX issues with the Bhaskara calculator by allowing users to type natural expressions like "2x² + 3x - 5" using new `x²` and `x` buttons. The `CalculatorEngine` will be adapted to support an `isEquationMode` where it buffers a string representation of the algebraic formula instead of eagerly calculating arithmetic. Upon evaluation, a new parser will extract the ABC coefficients and feed them to the existing unified `BhaskaraOperation`, which will explicitly display the parsed coefficients alongside the roots to guarantee transparency.

## Technical Context

**Language/Version**: Dart 3.x, Flutter  
**Primary Dependencies**: `provider` (State Management)  
**Storage**: N/A  
**Testing**: `flutter_test` (Unit and Widget Testing)  
**Target Platform**: Android/iOS/Web (Flutter cross-platform)
**Project Type**: mobile  
**Performance Goals**: Instant parsing (< 50ms) for regex operations  
**Constraints**: Must not break existing standard calculator functionality (addition, subtraction, etc.)  
**Scale/Scope**: Small extension to existing calculator logic, ~5 files impacted.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **I. Widget-Driven Architecture**: Adheres. We will add simple `OperationButton` widgets for `x²` and `x`. No complex state inside the UI.
- **II. Test-First Reliability (NON-NEGOTIABLE)**: Adheres. We will write robust parser tests checking edge cases (`-x²`, no constant, etc.) before writing the parser logic.
- **III. State & Logic Separation**: Adheres. The parsing logic will be in a pure utility class (`QuadraticParser`), and state management remains within `CalculatorEngine` (ChangeNotifier).
- **IV. Lint & Style Compliance**: Adheres. We will ensure `flutter analyze` passes.
- **V. Asset & Localization Discipline**: N/A for this specific math feature, though strings will be extracted if a generic string file exists.

## Project Structure

### Documentation (this feature)

```text
specs/002-bhaskara-fix/
├── plan.md              # This file
├── research.md          # Phase 0 output
├── data-model.md        # Phase 1 output
├── quickstart.md        # Phase 1 output
├── contracts/           # Phase 1 output
└── tasks.md             # (To be generated)
```

### Source Code (repository root)

```text
lib/
├── src/calculator/
│   ├── domain/
│   │   ├── bhaskara_operation.dart       (Modify output format)
│   │   ├── quadratic_parser.dart         [NEW]
│   ├── logic/
│   │   ├── calculator_engine.dart        (Modify to support equation mode)
│   │   ├── calculator_state.dart         (Add mode flag)
│   ├── presentation/
│   │   └── widgets/
│   │       ├── calculator_grid.dart      (Add x² and x buttons)

test/
├── bhaskara_operation_test.dart          (Update expected outputs)
├── quadratic_parser_test.dart            [NEW]
```

**Structure Decision**: Option 1 (Single Project). We are directly modifying the existing layered architecture of the Flutter app.

## Complexity Tracking

No violations of the Constitution identified. Complexity is appropriate.

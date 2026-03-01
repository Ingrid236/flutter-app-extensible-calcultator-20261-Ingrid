# Implementation Plan: Bhaskara Equation Solver

**Branch**: `001-bhaskara` | **Date**: 2026-02-28 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/001-bhaskara/spec.md`

**Note**: This template is filled in by the `/speckit.plan` command. See `.specify/templates/plan-template.md` for the execution workflow.

## Summary

Add a new calculator operation to solve quadratic formulas using Bhaskara's equation. The technical approach involves adding a new `BhaskaraOperation` and determining how to handle 3 sequential inputs (`a`, `b`, `c`) in an engine designed for binary operations.

## Technical Context

**Language/Version**: Dart 3.x, Flutter  
**Primary Dependencies**: provider, flutter_lints  
**Storage**: N/A  
**Testing**: flutter test  
**Target Platform**: Flutter (Cross-platform)
**Project Type**: single (Flutter App)  
**Performance Goals**: Instantaneous calculation (synchronous)  
**Constraints**: The existing `CalculatorEngine` and `CalculatorState` only store one `accumulator` and one `pendingOperation`. They do not currently support multi-step n-ary operations (like 3 parameters). [NEEDS CLARIFICATION: How to input 3 sequential values for Bhaskara using the existing calculator engine and architecture without rewriting the entire state class and engine?]  
**Scale/Scope**: 1 new mathematically self-contained operation, minimal necessary state modifications.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- [x] **I. Widget-Driven Architecture**: The UI is split into `CalculatorScreen`, `CalculatorGrid`, `CalculatorDisplay`. 
- [x] **II. Test-First Reliability**: Verified existence of `test/calculator_engine_test.dart`. We will add tests for the new operation.
- [x] **III. State & Logic Separation**: The project uses `CalculatorEngine` (ChangeNotifier) to separate logic. We must maintain this pattern.
- [x] **IV. Lint & Style Compliance**: `flutter_lints` is used. Code will follow Dart style (camelCase, PascalCase).
- [x] **V. Asset & Localization Discipline**: N/A for this mathematical isolated feature (no assets needed unless icon is added).

## Project Structure

### Documentation (this feature)

```text
specs/001-bhaskara/
├── plan.md              # This file (/speckit.plan command output)
├── research.md          # Phase 0 output (/speckit.plan command)
├── data-model.md        # Phase 1 output (/speckit.plan command)
├── quickstart.md        # Phase 1 output (/speckit.plan command)
├── contracts/           # Phase 1 output (/speckit.plan command)
└── tasks.md             # Phase 2 output (/speckit.tasks command - NOT created by /speckit.plan)
```

### Source Code (repository root)

```text
lib/
├── src/
│   ├── calculator/
│   │   ├── domain/
│   │   │   └── operation.dart
│   │   │   └── bhaskara_operation.dart  # NEW
│   │   ├── logic/
│   │   │   ├── calculator_engine.dart
│   │   │   └── calculator_state.dart
│   │   └── presentation/

test/
├── calculator_engine_test.dart
├── bhaskara_operation_test.dart  # NEW
```

**Structure Decision**: Option 1 (Single Project) is used because this is a standard Flutter app structure inside `lib/`.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

*(No violations)*

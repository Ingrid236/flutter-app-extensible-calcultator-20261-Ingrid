# Tasks: Bhaskara Fix

**Input**: Design documents from `/specs/002-bhaskara-fix/`
**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, contracts/

**Tests**: Tests are included (TDD approach explicitly mentioned in Constitution II. Test-First Reliability).

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Phase 1: Setup

**Purpose**: Not necessary for this additive feature.

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure adjustments to support "Equation Mode" in the calculator instance.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [ ] T001 Modify `CalculatorState` in `lib/src/calculator/logic/calculator_state.dart` to include `isEquationMode` (bool, default false).
- [ ] T002 Add `addVariable(String varName)` to `CalculatorEngine` in `lib/src/calculator/logic/calculator_engine.dart` which sets `isEquationMode = true` and appends the variable to the display.
- [ ] T003 Update `CalculatorEngine.onOperationPressed` to append `symbol` to display instead of evaluating if `isEquationMode` is true.
- [ ] T004 Update `CalculatorEngine.onClearPressed` to reset `isEquationMode` to false.

**Checkpoint**: Foundation ready - the engine can now buffer mathematical algebraic strings without attempting eager arithmetic evaluation.

---

## Phase 3: User Story 1 - Natural Quadratic Equation Input (Priority: P1) 🎯 MVP

**Goal**: As a user, I want to type quadratic equations naturally using the `x²` and `x` buttons.

**Independent Test**: Click numbers and the new UI buttons and visually confirm the screen shows the concatenated string perfectly, e.g. `2x² + 3x - 5`.

### Tests for User Story 1 ⚠️

- [ ] T005 [US1] Create unit test for `CalculatorEngine` in `test/calculator_engine_test.dart` verifying `isEquationMode` behavior when `addVariable` is called.

### Implementation for User Story 1

- [ ] T006 [US1] Open `lib/src/calculator/presentation/widgets/calculator_grid.dart` and add `OperationButton` for `x²` mapping to `engine.addVariable('x²')`.
- [ ] T007 [US1] Add `OperationButton` for `x` mapping to `engine.addVariable('x')` in `CalculatorGrid`.

**Checkpoint**: User can type algebraic expressions into the calculator display.

---

## Phase 4: User Story 2 - Coefficient Identification Display (Priority: P2)

**Goal**: Parser accurately extracts components string and displays them for transparency.

**Independent Test**: Running parser tests with inputs like `2x² + 3x - 5` extracts `[2, 3, -5]`. In UI, pressing `=` updates screen showing "A=?, B=?, C=?".

### Tests for User Story 2 ⚠️

> **NOTE: Write these tests FIRST, ensure they FAIL before implementation**

- [ ] T008 [P] [US2] Create `test/quadratic_parser_test.dart` covering explicit positive/negative extraction (`2x²-3x+5` -> `2, -3, 5`).
- [ ] T009 [P] [US2] Add test in `quadratic_parser_test.dart` handling implicit `1` or `-1` (`x²-x+1` -> `1, -1, 1`).
- [ ] T010 [P] [US2] Add test in `quadratic_parser_test.dart` handling missing terms (`2x²-4` -> `2, 0, -4`).

### Implementation for User Story 2

- [ ] T011 [US2] Create `QuadraticParser` class in `lib/src/calculator/domain/quadratic_parser.dart` to extract A, B, and C as per data-model and tests.

**Checkpoint**: Parser works perfectly in isolation via testing routines.

---

## Phase 5: User Story 3 - Correct Root Calculation (Priority: P1)

**Goal**: Modify Bhaskara operation execution and hook it sequentially up through the Calculator engine.

**Independent Test**: Complete equation output displays coefficients isolated cleanly over the roots calculated results.

### Tests for User Story 3 ⚠️

- [ ] T012 [P] [US3] Update `test/bhaskara_operation_test.dart` to assert the returned strings prepend the `A=..., B=..., C=...` formatted banner.

### Implementation for User Story 3

- [ ] T013 [US3] Update `BhaskaraOperation.execute` in `lib/src/calculator/domain/bhaskara_operation.dart` to return the formatted strings with coefficients prepended (e.g. `A=a, B=b, C=c\n\n...`).
- [ ] T014 [US3] Update `CalculatorEngine.onEqualsPressed` to evaluate using `QuadraticParser` and `BhaskaraOperation` if `isEquationMode` is actively true, finally rendering the total textual result on screen.

**Checkpoint**: The complete workflow from button press to parsing to calculated output with coefficient context is done.

---

## Phase N: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories.

- [ ] T015 Run local static analysis `flutter analyze` and fix any warnings.
- [ ] T016 Run full test suite `flutter test`.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: N/A.
- **Foundational (Phase 2)**: Starts immediately. BLOCKS all user stories.
- **User Stories (Phase 3+)**: All depend on Foundational phase completion. Implement sequentially Phase 3 -> Phase 4 -> Phase 5.
- **Polish (Final Phase)**: Depends on all desired user stories being complete.

### User Story Dependencies

- **User Story 1 (P1)**: Can start after Foundational Phase 2.
- **User Story 2 (P2)**: Can start in parallel to User Story 1 (they are mostly independent, UI inputs vs parsing).
- **User Story 3 (P1)**: Depends on User Story 2 (parsing mechanism) being complete to hook up.

### Parallel Opportunities

- The creation of parsing regex expressions (T008-T011) can be done in absolute isolation while another developer maps the UI constraints in `CalculatorEngine` and `CalculatorGrid` (T001-T007).

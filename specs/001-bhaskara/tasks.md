# Tasks: Bhaskara Equation Solver

**Input**: Design documents from `/specs/001-bhaskara/`
**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/bhaskara_contract.md, quickstart.md

**Tests**: Tests are included (TDD approach requested by Constitution II. Test-First Reliability).

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Phase 1: Setup

**Purpose**: Not necessary for this feature, as it's an additive feature to an existing project.

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure adjustments to support n-ary operations.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [ ] T001 Modify `CalculatorState` in `lib/src/calculator/logic/calculator_state.dart` to support `secondaryOperands` List<double>. Ensure backwards compatibility.
- [ ] T002 Update `Operation` base class in `lib/src/calculator/domain/operation.dart` changing `execute` signature to return `dynamic` and accept `List<double> operands`.
- [ ] T003 Update existing operations (e.g. Addition, Square Root, etc if existing) in `lib/...` to match new `dynamic execute(List<double> operands)` signature.
- [ ] T004 Modify `CalculatorEngine` in `lib/src/calculator/logic/calculator_engine.dart` to accumulate operands in state until `operands.length == operation.argCount` before calling `_calculate()`.
- [ ] T005 Update `_formatResult` in `calculator_engine.dart` to naturally handle `String` returns bypassing `double` coercion if needed.
- [ ] T006 Update `test/calculator_engine_test.dart` to fix any compilation errors caused by the new `Operation` interface and verify basic arithmetic still works.

**Checkpoint**: Foundation ready - the engine now supports inputs of arbitrary length and String returns.

---

## Phase 3: User Story 1 - Solve Equation with Two Real Roots (Priority: P1) 🎯 MVP

**Goal**: Calculate the roots of a quadratic equation where Delta > 0, so that I can see the two distinct real solutions.

**Independent Test**: Can be fully tested by providing coefficients (e.g., a=1, b=-3, c=2) and verifying it returns x1=2, x2=1.

### Tests for User Story 1 ⚠️

> **NOTE: Write these tests FIRST, ensure they FAIL before implementation**

- [ ] T007 [US1] Create unit test for `BhaskaraOperation` Delta > 0 in `test/bhaskara_operation_test.dart`.

### Implementation for User Story 1

- [ ] T008 [US1] Create `BhaskaraOperation` in `lib/src/calculator/domain/bhaskara_operation.dart`.
- [ ] T009 [US1] Implement execution logic for Delta > 0.
- [ ] T010 [US1] Register `BhaskaraOperation` in `CalculatorGrid` (`lib/src/calculator/presentation/widgets/calculator_grid.dart`) so the user can click it.

**Checkpoint**: At this point, User Story 1 should be fully functional.

---

## Phase 4: User Story 2 - Solve Equation with One Real Root (Priority: P2)

**Goal**: Calculate the roots when Delta = 0, so that I can see the single real solution.

**Independent Test**: Can be tested by providing coefficients (e.g., a=1, b=-2, c=1) and verifying it returns x=1.

### Tests for User Story 2 ⚠️

- [ ] T011 [P] [US2] Add unit test for Delta = 0 to `test/bhaskara_operation_test.dart`.

### Implementation for User Story 2

- [ ] T012 [US2] Update `BhaskaraOperation.execute` to handle `Delta == 0` and return formatted "x=...".

**Checkpoint**: User Stories 1 AND 2 should both work independently.

---

## Phase 5: User Story 3 - Handle Equation with No Real Roots (Priority: P3) + Edge Cases

**Goal**: Inform when the equation has no real roots (Delta < 0) or is invalid (a=0).

**Independent Test**: Can be tested by providing coefficients (e.g., a=1, b=1, c=1 for Delta < 0; or a=0 for invalid) and verifying messages.

### Tests for User Story 3 ⚠️

- [ ] T013 [P] [US3] Add unit test for Delta < 0 to `test/bhaskara_operation_test.dart`.
- [ ] T014 [P] [US3] Add unit test for a=0 to `test/bhaskara_operation_test.dart`.

### Implementation for User Story 3

- [ ] T015 [US3] Update `BhaskaraOperation.execute` to handle `Delta < 0` and return "não existem raízes reais".
- [ ] T016 [US3] Update `BhaskaraOperation.execute` to handle `a == 0` validation and return "Erro: a=0 não é equação do 2º grau".

**Checkpoint**: All user stories should now be independently functional.

---

## Phase N: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories

- [ ] T017 [P] Code cleanup and review against `flutter_lints`.
- [ ] T018 Run quickstart.md validation locally `flutter test`.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: N/A.
- **Foundational (Phase 2)**: Starts immediately. BLOCKS all user stories.
- **User Stories (Phase 3+)**: All depend on Foundational phase completion. Implement sequentially P1 -> P2 -> P3.
- **Polish (Final Phase)**: Depends on all desired user stories being complete.

### User Story Dependencies

- **User Story 1 (P1)**: Can start after Foundational (Phase 2)
- **User Story 2 (P2)**: Can start after Phase 3.
- **User Story 3 (P3)**: Can start after Phase 4.

### Parallel Opportunities

- Tests (T011, T013, T014) can be written in parallel by different team members while logic is being implemented if desired, though normally TDD dictates write test -> write logic sequentially.

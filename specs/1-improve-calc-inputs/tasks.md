---
description: "Task list for improve-calc-inputs feature"
---

# Tasks: improve-calc-inputs

**Input**: Design documents from `/specs/1-improve-calc-inputs/`
**Prerequisites**: plan.md, spec.md, data-model.md, quickstart.md

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization and basic structure

- [x] T001 Verify/create utility directories `lib/src/calculator/utils/`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core infrastructure utilities that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [x] T002 [P] Create `CalculatorException` class in `lib/src/calculator/domain/calculator_exception.dart`
- [x] T003 [P] Implement `NumberParser` utility in `lib/src/calculator/utils/number_parser.dart`
- [x] T004 [P] Implement `ErrorHandler` utility in `lib/src/calculator/utils/error_handler.dart`

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - Decimal Input (Priority: P1) 🎯 MVP

**Goal**: Permitir inserção de números decimais usando ponto ou vírgula.

**Independent Test**: Inserir "3.5" ou "3,5" e verificar se o cálculo final avalia o número processado corretamente como double.

### Implementation for User Story 1

- [x] T005 [US1] Update `CalculatorEngine` in `lib/src/calculator/logic/calculator_engine.dart` to support tracking decimal logic with `addString` (replacing `addDigit`).
- [x] T006 [US1] Update `CalculatorEngine` in `lib/src/calculator/logic/calculator_engine.dart` parsing logic to utilize `NumberParser.parse()`.
- [x] T007 [US1] Update `CalculatorGrid` in `lib/src/calculator/presentation/widgets/calculator_grid.dart` to add the `.` button.

**Checkpoint**: At this point, User Story 1 should be fully functional and testable independently.

---

## Phase 4: User Story 2 - Negative Numbers (Priority: P1)

**Goal**: Permitir inverter o sinal do número inserido no visor para realização de subtrações algébricas.

**Independent Test**: Pressionar "+/-", ver tela atualizar para valores sinalizados (ex: "-5") e computar corretamente nas próximas equalizações.

### Implementation for User Story 2

- [x] T008 [US2] Implement `toggleSign()` function in `CalculatorEngine` at `lib/src/calculator/logic/calculator_engine.dart`.
- [x] T009 [US2] Update `CalculatorGrid` in `lib/src/calculator/presentation/widgets/calculator_grid.dart` to add the `+/-` toggle sign button.

**Checkpoint**: At this point, User Stories 1 AND 2 should both work independently.

---

## Phase 5: User Story 3 - Robust Error Handling (Priority: P2)

**Goal**: Padronizar exibição e disparos de erros como divisão por zero e raízes negativas devolvendo exceções amigáveis em tela.

**Independent Test**: Dividir número por 0, ou requisitar raíz de um negativo e visualizar mensagem estilizada clara.

### Implementation for User Story 3

- [x] T010 [P] [US3] Update `DivisionOperation` at `lib/src/calculator/domain/operations/division.dart` to throw `CalculatorException` when dividing by zero.
- [x] T011 [P] [US3] Update `SqrtOperation` at `lib/src/calculator/domain/operations/sqrt.dart` to throw `CalculatorException` instead of Exception on negative roots.
- [x] T012 [P] [US3] Update `BhaskaraOperation` at `lib/src/calculator/domain/bhaskara_operation.dart` to throw `CalculatorException` on calculation failures rather than returning formatted string directly.
- [x] T013 [US3] Update `CalculatorEngine` at `lib/src/calculator/logic/calculator_engine.dart` to wrap operations executions in `try/catch` and utilize `ErrorHandler.handle()` to recover user strings.
- [x] T014 [US3] Update `CalculatorDisplay` at `lib/src/calculator/presentation/widgets/calculator_display.dart` to highlight `mainDisplay` with an error color if an exception message is presented.

**Checkpoint**: All user stories should now be independently functional.

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories

- [x] T015 Run automated verification with `flutter test`.
- [x] T016 Execute manual GUI test to visually assure layouts align cleanly inside the CalculatorGrid.

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phase 3+)**: All depend on Foundational phase completion
  - User stories can then proceed in parallel if modified modules don't conflict, otherwise sequentially (US1 → US2 → US3)
- **Polish (Final Phase)**: Depends on all desired user stories being complete

### User Story Dependencies

- **User Story 1 (P1)**: Depends on Foundational utilities (`NumberParser`).
- **User Story 2 (P1)**: Largely independent from US1. Can happen side-by-side. Focus on Grid and Engine.
- **User Story 3 (P2)**: Depends on Foundational utilities (`ErrorHandler`, `CalculatorException`). Also impacts Engine and Grid layout somewhat independently.

### Parallel Opportunities

- Foundation assignments (T002, T003, T004) can be developed entirely decoupled from each other.
- The Domain Operation changes in US3 (T010, T011, T012) can be accomplished concurrently as they affect disjoint atomic classes.

---

## Implementation Strategy

### Incremental Delivery

1. Complete Setup + Foundational → Foundation is ready.
2. Deliver User Story 1 (Decimal features) → Visually check parsing inputs.
3. Deliver User Story 2 (Sign flip) → Visually check toggle logic on values.
4. Deliver User Story 3 (Exceptions coverage) → Visual check formatted message texts.

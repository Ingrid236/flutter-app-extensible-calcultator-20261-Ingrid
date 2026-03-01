# Feature Specification: Bhaskara Equation Solver

**Feature Branch**: `001-bhaskara`
**Created**: 2026-02-28
**Status**: Draft
**Input**: User description: "Você é um desenvolvedor senior e criou uma calculadora e agora quer adicionar a funcionalidade que resolve equações do segundo grau utilizando a Fórmula de Bhaskara. A função deve receber três parâmetros: a, b e c, validar se a != 0, calcular Delta e retornar as raízes reais. Integração ao fluxo existente sem quebrar compatibilidade."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Solve Equation with Two Real Roots (Priority: P1)
As a user, I want to calculate the roots of a quadratic equation where Delta > 0, so that I can see the two distinct real solutions.
**Why this priority**: Solving standard quadratic equations is the core functionality.
**Independent Test**: Can be fully tested by providing coefficients (e.g., a=1, b=-3, c=2) and verifying it returns x1=2, x2=1.
**Acceptance Scenarios**:
1. **Given** the calculator in its standard state, **When** I trigger the 'bhaskara' operation with `a=1`, `b=-3`, and `c=2`, **Then** the system returns `x1=2` and `x2=1`.

### User Story 2 - Solve Equation with One Real Root (Priority: P2)
As a user, I want to calculate the roots when Delta = 0, so that I can see the single real solution.
**Why this priority**: Covers boundary cases of the Bhaskara formula.
**Independent Test**: Can be tested by providing coefficients (e.g., a=1, b=-2, c=1) and verifying it returns x=1.
**Acceptance Scenarios**:
1. **Given** the calculator in its standard state, **When** I trigger the 'bhaskara' operation with `a=1`, `b=-2`, and `c=1`, **Then** the system returns a single real root `x=1`.

### User Story 3 - Handle Equation with No Real Roots (Priority: P3)
As a user, I want to be informed when the equation has no real roots (Delta < 0).
**Why this priority**: Prevents the application from crashing and provides a good user experience for invalid mathematical states in Real numbers.
**Independent Test**: Can be tested by providing coefficients (e.g., a=1, b=1, c=1) and verifying it returns an appropriate message.
**Acceptance Scenarios**:
1. **Given** the calculator in its standard state, **When** I trigger the 'bhaskara' operation with `a=1`, `b=1`, and `c=1`, **Then** the system returns a message "não existem raízes reais".

### Edge Cases
- What happens when `a = 0`? The system must return an error stating it is not a quadratic equation.
- How does system handle negative inputs for b or c? Handled naturally by standard mathematical operations.

## Requirements *(mandatory)*

### Functional Requirements
- **FR-001**: System MUST accept three numerical inputs representing coefficients `a`, `b`, and `c`.
- **FR-002**: System MUST validate that `a != 0`. If `a == 0`, return an explicit error message.
- **FR-003**: System MUST calculate Delta (Δ = b² - 4ac).
- **FR-004**: System MUST return two roots if Δ > 0 using the standard Bhaskara formula.
- **FR-005**: System MUST return one root if Δ = 0 using the simplified formula.
- **FR-006**: System MUST return "não existem raízes reais" if Δ < 0.

### Key Entities
- **Bhaskara Operation**: An operation that takes `a, b, c` and executes the mathematical validation and calculation.

## Success Criteria *(mandatory)*

### Measurable Outcomes
- **SC-001**: 100% of tested quadratic equations (Δ > 0, Δ = 0, Δ < 0) return the mathematically exact result or correct error message.
- **SC-002**: Addition of the operation maintains 0 regressions on existing operations.

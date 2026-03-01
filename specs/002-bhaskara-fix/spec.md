# Feature Specification: Bhaskara Fix

**Feature Branch**: `002-bhaskara-fix`  
**Created**: 2026-02-28  
**Status**: Draft  
**Input**: User description: "A operação não funcionou, ela aparece na tela, mas não realiza o cálculo corretamente, vamos tentar novamente! 1- bhaskara tem que estar dentro de operation, porque ela será uma nova operação. 2- Faça um novo botão x² e x para facilitar a implementação de bhaskara 3- Faça aparecer na tela, quando identificar a equação de segundo grau, a separação de coeficientes A, B e C."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Natural Quadratic Equation Input (Priority: P1)

As a user, I want to type quadratic equations naturally using the `x²` and `x` buttons (e.g., `2x² + 3x - 5`), so that it feels like a real mathematical expression rather than an abstract sequence of parameters.

**Why this priority**: Without natural input, the operation is confusing and error-prone for users to interact with.

**Independent Test**: Can be fully tested by clicking the sequence of numbers and the new `x²` and `x` buttons, and verifying that the display correctly shows the formatted mathematical expression.

**Acceptance Scenarios**:

1. **Given** the calculator is empty, **When** the user presses `2`, `x²`, `+`, `3`, `x`, `-`, `5`, **Then** the display shows `2x² + 3x - 5`.
2. **Given** the calculator is empty, **When** the user presses `x²`, `-`, `x`, **Then** the display shows `x² - x`.

---

### User Story 2 - Coefficient Identification Display (Priority: P2)

As a user, when I evaluate a quadratic equation, I want the calculator to display the identified coefficients (A, B, and C) on the screen, so I can verify that the system correctly parsed my equation before seeing the final roots.

**Why this priority**: Provides transparency and builds user trust by confirming the parser interpreted the input correctly.

**Independent Test**: Can be tested by entering an equation and verifying that the UI explicitly shows the separated A, B, and C values (e.g., "A=2, B=3, C=-5") upon calculation.

**Acceptance Scenarios**:

1. **Given** the display shows `2x² + 3x - 5`, **When** the user asks to calculate (e.g., presses `=`), **Then** the screen displays the separated coefficients: `A=2, B=3, C=-5`.
2. **Given** the display shows `x² - 4`, **When** the user asks to calculate, **Then** the screen displays the coefficients `A=1, B=0, C=-4`.

---

### User Story 3 - Correct Root Calculation (Priority: P1)

As a user, I want the calculator to correctly apply Bhaskara's formula to the identified coefficients to solve the equation and show the roots.

**Why this priority**: It is the core functional requirement of the feature.

**Independent Test**: Can be tested by entering a complete equation and verifying the correct roots are appended to the result.

**Acceptance Scenarios**:

1. **Given** the equation `1x² - 3x + 2` is entered, **When** calculated, **Then** the display shows the coefficients and the roots: `x1=2, x2=1`.
2. **Given** the equation `x² + x + 1` is entered (Delta < 0), **When** calculated, **Then** the display indicates there are no real roots.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST provide a dedicated button for entering `x²`.
- **FR-002**: System MUST provide a dedicated button for entering `x`.
- **FR-003**: System MUST parse the visual expression containing `x²` and `x` to extract mathematical coefficients A, B, and C when an evaluation is triggered.
- **FR-004**: System MUST explicitly display the extracted A, B, and C coefficients on the screen after identifying a quadratic equation.
- **FR-005**: System MUST calculate the roots of the equation using Bhaskara's formula based on the extracted coefficients.
- **FR-006**: System MUST handle implicit coefficients (e.g., a standalone `x²` implies A=1, `-x` implies B=-1).
- **FR-007**: System MUST handle missing terms (e.g., `2x² - 5` implies B=0).
- **FR-008**: System MUST treat the Bhaskara logic under the umbrella of the `Operation` architecture, effectively processing the parsed string into the mathematical roots.

### Key Entities

- **Quadratic Expression**: Represents a string input containing variables `x²` and `x` alongside numerical coefficients and operators.
- **Coefficients**: The parsed numerical values (A, B, C) extracted from a Quadratic Expression.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Users can input a full quadratic equation like `2x² + 3x - 5` using the new buttons.
- **SC-002**: System correctly identifies coefficients for 100% of valid quadratic equations entered.
- **SC-003**: System displays the extracted A, B, and C coefficients clearly on the screen.
- **SC-004**: System correctly calculates and displays the roots using Bhaskara's formula alongside the coefficients.

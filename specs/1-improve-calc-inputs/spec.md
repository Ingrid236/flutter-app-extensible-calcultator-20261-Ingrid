# Feature Specification: improve-calc-inputs

**Feature Branch**: `1-improve-calc-inputs`  
**Created**: 2026-03-07  
**Status**: Draft  
**Input**: User description: "Melhorar o sistema de cálculo da calculadora para garantir que todas as operações aceitem corretamente números negativos e números decimais"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Decimal Input (Priority: P1)

Como usuário, quero poder inserir números decimais usando ponto ou vírgula, para realizar cálculos mais precisos.

**Why this priority**: Operações com decimais são fundamentais em qualquer calculadora.

**Independent Test**: Pode ser testado independentemente inserindo um número como "3.5" ou "3,5" e verificando se o motor matemático o processa como double corretamente.

**Acceptance Scenarios**:

1. **Given** a calculadora no estado inicial, **When** eu digito `3`, `,`, `5`, **Then** o display deve mostrar `3,5`.
2. **Given** o display mostra `3,5`, **When** eu pressiono `+` e `1` e `=`, **Then** o display deve mostrar `4.5` (ou `4,5` dependendo da formatação).

---

### User Story 2 - Negative Numbers (Priority: P1)

Como usuário, quero poder inserir números negativos para que eu possa subtrair ou realizar cálculos com valores abaixo de zero.

**Why this priority**: Essencial para uso adequado de operações algébricas.

**Independent Test**: Testar a inversão do sinal do número atualmente mostrado no display usando o botão '+/-'.

**Acceptance Scenarios**:

1. **Given** o display mostra `5`, **When** eu pressiono o botão de inverter sinal `+/-`, **Then** o display deve mostrar `-5`.
2. **Given** o display mostra `-5`, **When** eu pressiono `+` e `5` e `=`, **Then** o display deve mostrar `0`.

---

### User Story 3 - Robust Error Handling (Priority: P2)

Como usuário, quero ver mensagens de erro claras (ex: "Erro: Divisão por zero") em vez de um "Error" genérico, para entender por que uma operação falhou.

**Why this priority**: Melhora muito a experiência do usuário, tornando o app robusto e intuitivo.

**Independent Test**: Forçar divisão por zero ou raiz de número negativo e observar a mensagem gerada.

**Acceptance Scenarios**:

1. **Given** o display mostra `5`, **When** eu divido por `0`, **Then** o display deve mostrar uma mensagem começando com "Erro: Divisão por zero".
2. **Given** o display mostra `-9`, **When** eu chamo a raiz quadrada, **Then** o display deve mostrar "Erro: Raiz de negativo".

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: O sistema MUST aceitar a entrada de números com ponto ou vírgula.
- **FR-002**: O sistema MUST permitir que o sinal do número atual seja invertido (positivo para negativo, e vice-versa).
- **FR-003**: O sistema MUST tratar erros como divisão por zero e raízes inválidas retornando mensagens claras através de exceções.
- **FR-004**: O sistema MUST formatar erros amigavelmente de forma visual (ex: exibindo texto em vermelho).
- **FR-005**: A lógica matemática MUST ser extraída para classes utilitárias reutilizáveis (`NumberParser`, `ErrorHandler`).

### Key Entities

- **NumberParser**: Utilitário para formatar e converter strings com vírgula/ponto em valores `double`.
- **ErrorHandler**: Utilitário padronizado para mapear exceções e falhas para mensagens amigáveis ao usuário.
- **CalculatorException**: Tipo de exceção para representar falhas na camada de domíno (matemática).

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% das operações disponíveis suportam números decimais (vírgula e ponto).
- **SC-002**: 100% das operações disponíveis suportam entrada de números negativos.
- **SC-003**: O aplicativo nunca quebra ou exibe telas vermelhas do Flutter; erros retornam mensagens amigáveis exibidas no visor.

# Implementation Plan: improve-calc-inputs

**Branch**: `1-improve-calc-inputs` | **Date**: 2026-03-07 | **Spec**: [spec.md](../spec.md)
**Input**: Feature specification from `/specs/1-improve-calc-inputs/spec.md`

**Note**: This template is filled in by the `/speckit.plan` command. See `.specify/templates/plan-template.md` for the execution workflow.

## Summary

Melhorar o sistema de cálculo da calculadora para garantir que todas as operações aceitem corretamente números negativos e números decimais. O foco será construir uma validação robusta criando utilitários reutilizáveis para converter strings decimais em `double`, aplicar o comportamento visual do inversor de sinais `+/-` globalmente e disparar e formatar mensagens de erro intuitivas em falhas matemáticas (como as da divisão e Bhaskara).

## Technical Context

**Language/Version**: Dart (SDK do Flutter atual do repositório)  
**Primary Dependencies**: Flutter, Provider  
**Storage**: N/A  
**Testing**: Flutter Test `flutter test`  
**Target Platform**: Android, iOS, Web, Windows  
**Project Type**: mobile/web  
**Performance Goals**: N/A
**Constraints**: Garantir tratamento de exceção visual em tempo real, sem travamentos na interface do usuário. Respeitar as arquiteturas de `OperationsRegistry` pré-existentes.
**Scale/Scope**: Operações numéricas da calculadora básica.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- [x] I. Widget-Driven Architecture: As adições na UI utilizarão o `OperationButton` já existente ou widgets simples locais; sem adições de complexidade massiva na árvore.
- [x] II. Test-First Reliability (NON-NEGOTIABLE): Devemos adicionar/modificar testes de cálculo e parsing numérico a nível de widget e unitário se existente.
- [x] III. State & Logic Separation: Centralização da regra de cálculo na `CalculatorEngine` sendo modificada a aproveitar funções utilitárias unicamente designadas a este fim (`NumberParser`, `ErrorHandler`), retirando a responsabilidade de formatação/UI da controller.
- [x] IV. Lint & Style Compliance: Lints do Flutter respeitados conforme projeto inicial.
- [x] V. Asset & Localization Discipline: Não necessita inserção de novos assets. As mensagens das exceptions estão mapeadas e documentadas pela estrutura de `ErrorHandler` com foco e português conforme a spec estabelece.

Nenhuma violação aos princípios.

## Project Structure

### Documentation (this feature)

```text
specs/1-improve-calc-inputs/
├── plan.md              # This file (/speckit.plan command output)
├── data-model.md        # Phase 1 output (/speckit.plan command)
├── quickstart.md        # Phase 1 output (/speckit.plan command)
└── contracts/           # Phase 1 output (/speckit.plan command)
```

### Source Code (repository root)

```text
lib/src/calculator/
├── domain/
│   ├── calculator_exception.dart (NEW)
│   ├── operations/
│   │   ├── division.dart (MODIFIED)
│   │   └── sqrt.dart (MODIFIED)
│   └── bhaskara_operation.dart (MODIFIED)
├── logic/
│   └── calculator_engine.dart (MODIFIED)
├── presentation/
│   └── widgets/
│       ├── calculator_display.dart (MODIFIED)
│       └── calculator_grid.dart (MODIFIED)
└── utils/
    ├── error_handler.dart (NEW)
    └── number_parser.dart (NEW)
```

**Structure Decision**: A escolha foi concentrar ferramentas abstratas de parsing e tratamento na nova pasta `utils/` garantindo reusabilidade, separar e usar exceptions explícitos (`calculator_exception.dart`) que o engine possa isolar amigavelmente sem misturar as `Operation`s a referências exclusivas de UI.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

Nenhuma violação encontrada. Tratamento simples.

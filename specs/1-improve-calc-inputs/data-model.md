# Modelo de Dados: improve-calc-inputs

**Feature**: [spec.md](../spec.md)

Este documento define os componentes utilitários e de domínio para a implementação. Como este aplicativo é essencialmente local e focado na interface de lógica da calculadora, não há banco de dados ou APIs remotas envolvidas, logo focamos nos contratos de domínio e utilidades da aplicação.

## Entidades Principais

### `CalculatorException`
Exceção focada em transmitir os erros mapeados pela lógica de cálculo até a tela.

- **Herança**: `Exception`
- **Atributos**:
  - `message` (String): A mensagem de erro pronta para o usuário.
- **Transições de Estado**: Lançada pelos `Operation` e interceptada pelo `CalculatorEngine`.

### `NumberParser`
Classe puramente utilitária (estática) focado em conversão e validação segura de *Inputs* de calculadora.

- **Métodos**:
  - `static double parse(String input)`: Substitui vírgulas por pontos e invoca análise segura (`tryParse`). Retorna 0.0 caso em branco.
  - `static String format(double value)`: Modela a double removendo zeros redundantes a direita para melhor experiência.
  - `static bool canAppendDecimal(String currentDisplay)`: Validador contra múltiplos preenchimentos decimais no display do usuário (ex: evitar `3.5.5`).

### `ErrorHandler`
Classe utilitária para capturar e formatar exceções pro design da aplicação de forma centralizada.

- **Métodos**:
  - `static String handle(dynamic error)`: Recebe uma excetion qualquer e extrai uma mensagem legível. Se for `CalculatorException`, retorna `error.message`. Caso contrário (exceções Flutter/Dart) fornece text genérico amigável `Erro Desconhecido`.

---

## Estrutura da UI Atualizada

- Componentes envolvidos: 
  - `CalculatorEngine.dart`: Adaptações para rastrear se a entrada de `.` é permitida (`NumberParser.canAppendDecimal()`) e se há o disparo das operações de exceção dentro de um bloco `try-catch`.
  - `CalculatorGrid.dart`: O Layout da UI vai incluir de vez os botões `.`, `+/-`, formando o layout clássico de calculadora.

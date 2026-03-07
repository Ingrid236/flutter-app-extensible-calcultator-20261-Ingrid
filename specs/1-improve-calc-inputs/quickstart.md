# Quickstart

## Visão Geral do Projeto

A feature de "Melhorar Tratamento de Entradas Numéricas e Erros em Todas as Operações" (`1-improve-calc-inputs`) tem como objetivo implementar validações e interfaces com suporte seguro e correto a números decimais (inseridos contendo `,` ou `.`), aceitar números negativos através da inversão do display atual (`+/-`), e utilizar componentes utilitários de design (como o `CalculatorException`, `NumberParser` e o `ErrorHandler`) para devolver aos usuários o estado claro de exceções matemáticas (ex: "Atenção: A não deve ser 0", "Impossível raiz negativa").

## Como Começar

1. Fazer o checkout para a branch `1-improve-calc-inputs` do seu repositório local.
2. Iniciar com a criação de `lib/src/calculator/domain/calculator_exception.dart`.
3. Criar os diretórios e arquivos utilitários `lib/src/calculator/utils/number_parser.dart` e `error_handler.dart`.
4. Atualizar o `lib/src/calculator/logic/calculator_engine.dart` com as devidas alterações lógicas usando suas utilidades (incluindo o método para toggleSign e os try catch na execução do calculation).
5. Modificar e adaptar as operações (especificamente `DivisionOperation` e `SqrtOperation` e `BhaskaraOperation`) para atirarem exceções utilizando o novo `CalculatorException`.
6. Modificar `lib/src/calculator/presentation/widgets/calculator_grid.dart` para alocar e usar botões como o `.` e o `+/-` junto aos já criados.

## Dependências

Você utilizará o ecossistema e SDK nativos do Flutter na compilação. Nenhuma dependência externa será instalada. Rodar os testes caso necessário utilizando simplesmente `flutter test`.

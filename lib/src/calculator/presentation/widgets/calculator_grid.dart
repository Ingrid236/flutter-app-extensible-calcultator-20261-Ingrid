import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/operation.dart';
import '../../domain/operations_registry.dart';
import '../../domain/bhaskara_operation.dart';
import '../../logic/calculator_engine.dart';
import 'operation_button.dart';

class CalculatorGrid extends StatelessWidget {
  const CalculatorGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final registry = context.watch<OperationsRegistry>();
    final engine = context.read<CalculatorEngine>();

    final basicOps = registry.operations.toList();
    final extraOps = registry.operations
        .where((op) => !['+', '-', '×', '÷'].contains(op.symbol))
        .toList();

    const colorBege = Color(0xFFF1E8D9);
    const colorCinza = Color(0xFFBDBBB5);
    const colorCinzaEscuro = Color(0xFFACA39F);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Basic operations and numbers grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 4.0,
            children: [
              OperationButton(
                text: '7',
                color: colorBege,
                onPressed: () => engine.addDigit(7),
              ),
              OperationButton(
                text: '8',
                color: colorBege,
                onPressed: () => engine.addDigit(8),
              ),
              OperationButton(
                text: '9',
                color: colorBege,
                onPressed: () => engine.addDigit(9),
              ),
              _buildOpButton(engine, basicOps, '÷', color: colorCinza),

              OperationButton(
                text: '4',
                color: colorBege,
                onPressed: () => engine.addDigit(4),
              ),
              OperationButton(
                text: '5',
                color: colorBege,
                onPressed: () => engine.addDigit(5),
              ),
              OperationButton(
                text: '6',
                color: colorBege,
                onPressed: () => engine.addDigit(6),
              ),
              _buildOpButton(engine, basicOps, '×', color: colorCinza),

              OperationButton(
                text: '1',
                color: colorBege,
                onPressed: () => engine.addDigit(1),
              ),
              OperationButton(
                text: '2',
                color: colorBege,
                onPressed: () => engine.addDigit(2),
              ),
              OperationButton(
                text: '3',
                color: colorBege,
                onPressed: () => engine.addDigit(3),
              ),
              _buildOpButton(engine, basicOps, '-', color: colorCinza),

              OperationButton(
                text: 'C',
                color: colorCinzaEscuro,
                onPressed: engine.onClearPressed,
              ),
              OperationButton(
                text: '0',
                color: colorBege,
                onPressed: () => engine.addDigit(0),
              ),
              OperationButton(
                text: '=',
                color: colorCinza,
                onPressed: engine.onEqualsPressed,
              ),
              _buildOpButton(engine, basicOps, '+', color: colorCinza),
            ],
          ),

          const SizedBox(height: 24),
          const Divider(height: 1, color: colorCinzaEscuro),
          const SizedBox(height: 16),

          // Extra Operations section
          const Text(
            'Operações Avançadas',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: colorCinzaEscuro,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              _buildExtraButton(
                'x²',
                colorCinzaEscuro,
                () => engine.addVariable('x²'),
              ),
              _buildExtraButton(
                'x',
                colorCinzaEscuro,
                () => engine.addVariable('x'),
              ),
              ...extraOps.map((op) {
                // Determine if it's Bhaskara for special tracking
                if (op is BhaskaraOperation) {
                  return _buildExtraButton('Bhx', colorCinzaEscuro, () {
                    if (engine.state.isEquationMode) {
                      engine.onEqualsPressed();
                    } else {
                      engine.onOperationPressed(op);
                    }
                  });
                }
                return _buildExtraButton(
                  op.symbol,
                  colorCinzaEscuro,
                  () => engine.onOperationPressed(op),
                );
              }).toList(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExtraButton(String text, Color color, VoidCallback onPressed) {
    return SizedBox(
      width: 70,
      height: 45,
      child: OperationButton(text: text, color: color, onPressed: onPressed),
    );
  }

  Widget _buildOpButton(
    CalculatorEngine engine,
    List<Operation> ops,
    String symbol, {
    Color? color,
  }) {
    Operation? op;
    try {
      op = ops.firstWhere((o) => o.symbol == symbol);
    } catch (_) {
      op = null;
    }

    if (op == null) return const SizedBox.shrink();

    return OperationButton(
      text: symbol,
      color: color ?? Colors.grey[400],
      onPressed: () => engine.onOperationPressed(op!),
    );
  }
}

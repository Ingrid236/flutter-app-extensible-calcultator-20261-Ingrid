import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../logic/calculator_engine.dart';

class CalculatorDisplay extends StatelessWidget {
  const CalculatorDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CalculatorEngine>(
      builder: (context, engine, child) {
        String display = engine.state.display;
        String? coefficients;
        String mainDisplay = display;

        if (display.contains('\n\n')) {
          var parts = display.split('\n\n');
          coefficients = parts[0];
          mainDisplay = parts[1];
        }

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          alignment: Alignment.bottomRight,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (coefficients != null)
                Text(
                  coefficients,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[600],
                  ),
                ),
              if (coefficients != null) const SizedBox(height: 8),
              Text(
                mainDisplay,
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: mainDisplay.startsWith('Erro') ? Colors.red : null,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

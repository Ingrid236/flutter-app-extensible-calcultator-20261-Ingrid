import 'package:flutter/material.dart';
import 'widgets/calculator_display.dart';
import 'widgets/calculator_grid.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1E8D9), // bege
      appBar: AppBar(
        title: const Text(
          'Calculadora Extensível',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
            color: Colors.black87,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black87),
        centerTitle: true,
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
              CalculatorDisplay(),
              SizedBox(height: 20),
              CalculatorGrid(),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:apps_con_gelocalizacion_5/screens/calculator_screen.dart';
class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen()
    );
  }
}
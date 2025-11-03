import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _input = '';
  String _output = '';

  final List<String> buttons = [
    'AC',
    '()',
    '%',
    '÷',
    '7',
    '8',
    '9',
    'x',
    '4',
    '5',
    '6',
    '-',
    '1',
    '2',
    '3',
    '+',
    '0',
    '.',
    'DEL',
    '=',
  ];

  void _onButtonPress(String text) {
    setState(() {
      if (text == 'AC') {
        _input == '';
        _output == '';
      } else if (text == 'DEL') {
        if (_input.isNotEmpty) {
          _input == _input.substring(0, _input.length - 1);
        }
      } else if (text == '=') {
        _calculateResult();
      } else {
        _input += text;
      }
    });
  }

  void _calculateResult() {
    String expression = _input.replaceAll('X', '*').replaceAll('÷', '/');
    try {
      /*    ShuntingYardParser s = Parser(expression);
    ShuntingYardParser p = ShuntingYardParser();
    Expression exp = p.parse(expression) */
      Parser p = Parser();
      Expression exp = p.parse(expression);
    } catch (e) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(_input, style: const TextStyle(
                      color: Colors.white,
                      fontSize: 40.0
                    ),)
              ],),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'themes.dart';
import 'widgets/calc_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora Minimalista',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system, // Sigue el tema del dispositivo
      home: const CalculatorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({Key? key}) : super(key: key);

  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = '0';
  double? _firstOperand;
  String? _operator;
  bool _shouldResetDisplay = false;

  void _onDigit(String d) {
    setState(() {
      if (_shouldResetDisplay || _display == '0') {
        _display = d;
        _shouldResetDisplay = false;
      } else {
        _display = _display + d;
      }
    });
  }

  void _onDecimal() {
    setState(() {
      if (_shouldResetDisplay) {
        _display = '0.';
        _shouldResetDisplay = false;
      } else if (!_display.contains('.')) {
        _display = _display + '.';
      }
    });
  }

  void _onClear() {
    setState(() {
      _display = '0';
      _firstOperand = null;
      _operator = null;
      _shouldResetDisplay = false;
    });
  }

  void _onBackspace() {
    setState(() {
      if (_display.length <= 1) {
        _display = '0';
      } else {
        _display = _display.substring(0, _display.length - 1);
      }
    });
  }

  void _onOperator(String op) {
    setState(() {
      final current = double.tryParse(_display) ?? 0.0;
      if (_firstOperand == null) {
        _firstOperand = current;
      } else if (_operator != null && !_shouldResetDisplay) {
        _firstOperand = _compute(_firstOperand!, current, _operator!);
        _display = _format(_firstOperand!);
      }
      _operator = op;
      _shouldResetDisplay = true;
    });
  }

  void _onPercent() {
    setState(() {
      final current = double.tryParse(_display) ?? 0.0;
      _display = _format(current / 100.0);
    });
  }

  void _onEquals() {
    setState(() {
      final current = double.tryParse(_display) ?? 0.0;
      if (_firstOperand != null && _operator != null) {
        final result = _compute(_firstOperand!, current, _operator!);
        _display = _format(result);
        _firstOperand = null;
        _operator = null;
        _shouldResetDisplay = true;
      }
    });
  }

  double _compute(double a, double b, String operator) {
    switch (operator) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        if (b == 0) return 0; // evitar NaN
        return a / b;
      default:
        return b;
    }
  }

  String _format(double v) {
    if (v % 1 == 0) return v.toInt().toString();
    return v.toString();
  }

  Widget _buildButton(String label,
      {VoidCallback? onTap, Color? color, Color? textColor, int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: CalcButton(
          label: label,
          onTap: onTap ?? () {},
          color: color,
          textColor: textColor,
          flex: 1,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final operatorColor = isDark ? Colors.orangeAccent : Colors.black;

    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Display
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                alignment: Alignment.bottomRight,
                child: Text(
                  _display,
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 56),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),

            // Buttons
            Container(
              padding: const EdgeInsets.only(bottom: 20, left: 12, right: 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildButton('C', onTap: _onClear, color: Colors.transparent),
                      _buildButton('⌫', onTap: _onBackspace, color: Colors.transparent),
                      _buildButton('%', onTap: _onPercent, color: Colors.transparent),
                      _buildButton('÷', onTap: () => _onOperator('÷'), color: Colors.transparent, textColor: operatorColor),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('7', onTap: () => _onDigit('7')),
                      _buildButton('8', onTap: () => _onDigit('8')),
                      _buildButton('9', onTap: () => _onDigit('9')),
                      _buildButton('×', onTap: () => _onOperator('×'), textColor: operatorColor),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('4', onTap: () => _onDigit('4')),
                      _buildButton('5', onTap: () => _onDigit('5')),
                      _buildButton('6', onTap: () => _onDigit('6')),
                      _buildButton('-', onTap: () => _onOperator('-'), textColor: operatorColor),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('1', onTap: () => _onDigit('1')),
                      _buildButton('2', onTap: () => _onDigit('2')),
                      _buildButton('3', onTap: () => _onDigit('3')),
                      _buildButton('+', onTap: () => _onOperator('+'), textColor: operatorColor),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: CalcButton(
                            label: '0',
                            onTap: () => _onDigit('0'),
                            flex: 1,
                          ),
                        ),
                      ),
                      _buildButton('.', onTap: _onDecimal),
                      _buildButton('=', onTap: _onEquals, textColor: Colors.white, color: Colors.blueAccent),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

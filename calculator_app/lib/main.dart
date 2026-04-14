import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = '0';
  double? _firstOperand;
  String? _operator;
  bool _shouldResetDisplay = false;

  void _onDigitPress(String digit) {
    setState(() {
      if (_shouldResetDisplay || _display == '0') {
        _display = digit;
        _shouldResetDisplay = false;
      } else {
        _display += digit;
      }
    });
  }

  void _onDecimalPress() {
    if (_shouldResetDisplay) {
      setState(() {
        _display = '0.';
        _shouldResetDisplay = false;
      });
      return;
    }
    if (!_display.contains('.')) {
      setState(() {
        _display += '.';
      });
    }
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
    if (_shouldResetDisplay) return;
    setState(() {
      if (_display.length <= 1) {
        _display = '0';
      } else {
        _display = _display.substring(0, _display.length - 1);
      }
    });
  }

  void _onOperatorPress(String operator) {
    final currentValue = double.tryParse(_display);
    if (currentValue == null) return;

    if (_operator != null && !_shouldResetDisplay) {
      _calculate();
    } else {
      _firstOperand = currentValue;
    }

    setState(() {
      _operator = operator;
      _shouldResetDisplay = true;
    });
  }

  void _calculate() {
    if (_operator == null || _firstOperand == null) return;

    final secondOperand = double.tryParse(_display);
    if (secondOperand == null) return;

    double? result;
    switch (_operator) {
      case '+':
        result = _firstOperand! + secondOperand;
        break;
      case '−':
        result = _firstOperand! - secondOperand;
        break;
      case '×':
        result = _firstOperand! * secondOperand;
        break;
      case '÷':
        if (secondOperand == 0) {
          _showError('Cannot divide by zero');
          return;
        }
        result = _firstOperand! / secondOperand;
        break;
    }

    if (result == null) return;

    setState(() {
      _display = _formatResult(result!);
      _firstOperand = result;
      _operator = null;
      _shouldResetDisplay = true;
    });
  }

  void _onEquals() {
    if (_operator == null) return;
    _calculate();
  }

  String _formatResult(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final buttons = [
      'C',
      '⌫',
      '÷',
      '×',
      '7',
      '8',
      '9',
      '−',
      '4',
      '5',
      '6',
      '+',
      '1',
      '2',
      '3',
      '=',
      '0',
      '.',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Calculator'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  _display,
                  style: const TextStyle(
                    fontSize: 48,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              flex: 2,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const crossAxisCount = 4;
                  const spacing = 12.0;
                  final rowCount = (buttons.length / crossAxisCount).ceil();
                  final buttonWidth =
                      (constraints.maxWidth - spacing * (crossAxisCount - 1)) /
                          crossAxisCount;
                  final buttonHeight =
                      (constraints.maxHeight - spacing * (rowCount - 1)) /
                          rowCount;
                  final aspectRatio = buttonWidth > 0 && buttonHeight > 0
                      ? buttonWidth / buttonHeight
                      : 1.0;

                  return GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: buttons.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      mainAxisSpacing: spacing,
                      crossAxisSpacing: spacing,
                      childAspectRatio: aspectRatio,
                    ),
                    itemBuilder: (context, index) {
                      final label = buttons[index];
                      return _buildButton(label);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String label) {
    Color? background;
    VoidCallback? handler;

    if (label == 'C') {
      background = Colors.redAccent;
      handler = _onClear;
    } else if (label == '⌫') {
      background = Colors.orangeAccent;
      handler = _onBackspace;
    } else if (label == '=') {
      background = Colors.green;
      handler = _onEquals;
    } else if (['+', '−', '×', '÷'].contains(label)) {
      background = Colors.blueAccent;
      handler = () => _onOperatorPress(label);
    } else if (label == '.') {
      handler = _onDecimalPress;
    } else {
      handler = () => _onDigitPress(label);
    }

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: background,
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontSize: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: handler,
      child: Text(label),
    );
  }
}

import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator UI',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0F),
      body: SafeArea(
        child: Column(
          children: [
            // Display
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    Text(
                      '12 + 7',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.white54,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '19',
                      style: TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Buttons
            Expanded(
              flex: 7,
              child: Container(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    _row([
                      CalcButton(label: 'AC', type: BtnType.function),
                      CalcButton(label: '+/-', type: BtnType.function),
                      CalcButton(label: '%', type: BtnType.function),
                      CalcButton(label: '÷', type: BtnType.op),
                    ]),
                    _row([
                      CalcButton(label: '7'),
                      CalcButton(label: '8'),
                      CalcButton(label: '9'),
                      CalcButton(label: '×', type: BtnType.op),
                    ]),
                    _row([
                      CalcButton(label: '4'),
                      CalcButton(label: '5'),
                      CalcButton(label: '6'),
                      CalcButton(label: '−', type: BtnType.op),
                    ]),
                    _row([
                      CalcButton(label: '1'),
                      CalcButton(label: '2'),
                      CalcButton(label: '3'),
                      CalcButton(label: '+', type: BtnType.op),
                    ]),
                    _row([
                      CalcButton(label: '0', isWide: true),
                      CalcButton(label: '.'),
                      CalcButton(label: '=', type: BtnType.equals),
                    ]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _row(List<Widget> children) {
    return Expanded(
      child: Row(
        children: children
            .map((w) => Expanded(
          flex: w is CalcButton && w.isWide ? 2 : 1,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: w,
          ),
        ))
            .toList(),
      ),
    );
  }
}

enum BtnType { normal, op, function, equals }

class CalcButton extends StatelessWidget {
  final String label;
  final BtnType type;
  final bool isWide;

  const CalcButton({
    super.key,
    required this.label,
    this.type = BtnType.normal,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;

    switch (type) {
      case BtnType.op:
        bg = const Color(0xFF2A2A35);
        fg = Colors.white;
        break;
      case BtnType.function:
        bg = const Color(0xFF1E1E26);
        fg = Colors.white70;
        break;
      case BtnType.equals:
        bg = const Color(0xFFFFB020);
        fg = Colors.black;
        break;
      case BtnType.normal:
        bg = const Color(0xFF14141B);
        fg = Colors.white;
        break;
    }

    return ElevatedButton(
      onPressed: () {
        // ЛОГИКИ НЕТ — задание только UI
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

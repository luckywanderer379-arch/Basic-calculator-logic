import 'package:flutter/material.dart';

import '../controllers/calculator_controller.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  late final CalculatorController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CalculatorController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: const Color(0xFF0B0B0F),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    alignment: Alignment.bottomRight,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 32,
                          child: Text(
                            _controller.expression,
                            style: const TextStyle(
                              fontSize: 24,
                              color: Colors.white54,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _controller.display,
                          style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 7,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        _row([
                          CalcButton(
                            label: 'AC',
                            type: BtnType.function,
                            onPressed: _controller.press,
                          ),
                          CalcButton(
                            label: '+/-',
                            type: BtnType.function,
                            onPressed: _controller.press,
                          ),
                          CalcButton(
                            label: '%',
                            type: BtnType.function,
                            onPressed: _controller.press,
                          ),
                          CalcButton(
                            label: '÷',
                            type: BtnType.op,
                            onPressed: _controller.press,
                          ),
                        ]),
                        _row([
                          CalcButton(label: '7', onPressed: _controller.press),
                          CalcButton(label: '8', onPressed: _controller.press),
                          CalcButton(label: '9', onPressed: _controller.press),
                          CalcButton(
                            label: '×',
                            type: BtnType.op,
                            onPressed: _controller.press,
                          ),
                        ]),
                        _row([
                          CalcButton(label: '4', onPressed: _controller.press),
                          CalcButton(label: '5', onPressed: _controller.press),
                          CalcButton(label: '6', onPressed: _controller.press),
                          CalcButton(
                            label: '−',
                            type: BtnType.op,
                            onPressed: _controller.press,
                          ),
                        ]),
                        _row([
                          CalcButton(label: '1', onPressed: _controller.press),
                          CalcButton(label: '2', onPressed: _controller.press),
                          CalcButton(label: '3', onPressed: _controller.press),
                          CalcButton(
                            label: '+',
                            type: BtnType.op,
                            onPressed: _controller.press,
                          ),
                        ]),
                        _row([
                          CalcButton(
                            label: '0',
                            isWide: true,
                            onPressed: _controller.press,
                          ),
                          CalcButton(label: '.', onPressed: _controller.press),
                          CalcButton(
                            label: '=',
                            type: BtnType.equals,
                            onPressed: _controller.press,
                          ),
                        ]),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Widget _row(List<Widget> children) {
    return Expanded(
      child: Row(
        children: children
            .map(
              (widget) => Expanded(
            flex: widget is CalcButton && widget.isWide ? 2 : 1,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: widget,
            ),
          ),
        )
            .toList(),
      ),
    );
  }
}

enum BtnType {
  normal,
  op,
  function,
  equals,
}

class CalcButton extends StatelessWidget {
  final String label;
  final BtnType type;
  final bool isWide;
  final void Function(String label) onPressed;

  const CalcButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = BtnType.normal,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor;
    final Color foregroundColor;

    switch (type) {
      case BtnType.op:
        backgroundColor = const Color(0xFF2A2A35);
        foregroundColor = Colors.white;
        break;
      case BtnType.function:
        backgroundColor = const Color(0xFF1E1E26);
        foregroundColor = Colors.white70;
        break;
      case BtnType.equals:
        backgroundColor = const Color(0xFFFFB020);
        foregroundColor = Colors.black;
        break;
      case BtnType.normal:
        backgroundColor = const Color(0xFF14141B);
        foregroundColor = Colors.white;
        break;
    }

    return ElevatedButton(
      onPressed: () => onPressed(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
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
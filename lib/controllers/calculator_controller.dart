import 'package:flutter/foundation.dart';

import '../models/calculator_model.dart';

class CalculatorController extends ChangeNotifier {
  final CalculatorModel _model = CalculatorModel();

  String get display => _model.display;
  String get expression => _model.expression;

  void press(String key) {
    switch (key) {
      case 'AC':
        _model.resetAll();
        notifyListeners();
        return;

      case '+/-':
        _toggleSign();
        notifyListeners();
        return;

      case '%':
        _percent();
        notifyListeners();
        return;

      case '=':
        _equals();
        notifyListeners();
        return;

      case '.':
        _dot();
        notifyListeners();
        return;

      default:
        if (_isOperatorKey(key)) {
          _operator(key);
          notifyListeners();
          return;
        }

        if (_isDigit(key)) {
          _digit(key);
          notifyListeners();
          return;
        }
    }
  }

  void _digit(String digit) {
    if (_model.justEvaluated && _model.tokens.isEmpty) {
      _model.resetAll();
    }

    final current = _model.currentInput;

    if (!_model.inputEdited) {
      _model.setCurrentInput(digit, edited: true);
      return;
    }

    if (current == '0') {
      _model.setCurrentInput(digit, edited: true);
    } else if (current == '-0') {
      _model.setCurrentInput('-$digit', edited: true);
    } else {
      _model.setCurrentInput(current + digit, edited: true);
    }
  }

  void _dot() {
    if (_model.justEvaluated && _model.tokens.isEmpty) {
      _model.resetAll();
    }

    final current = _model.currentInput;

    if (!_model.inputEdited) {
      _model.setCurrentInput('0.', edited: true);
      return;
    }

    if (!current.contains('.')) {
      _model.setCurrentInput('$current.', edited: true);
    }
  }

  void _operator(String operatorKey) {
    final operator = _mapOperator(operatorKey);

    if (_model.justEvaluated && _model.tokens.isEmpty) {
      _model.justEvaluated = false;
      _model.tokens.add(_model.currentInput);
      _model.setCurrentInput('0', edited: false);
    }

    if (_model.tokens.isEmpty) {
      _model.tokens.add(_model.currentInput);
      _model.tokens.add(operator);
      _model.setCurrentInput('0', edited: false);
      return;
    }

    if (_isOperatorToken(_model.tokens.last)) {
      if (_model.inputEdited) {
        _model.tokens.add(_model.currentInput);
        _model.tokens.add(operator);
        _model.setCurrentInput('0', edited: false);
      } else {
        _model.tokens[_model.tokens.length - 1] = operator;
        _model.rebuildExpression();
      }

      return;
    }

    if (_model.inputEdited) {
      _model.tokens.add(_model.currentInput);
      _model.setCurrentInput('0', edited: false);
    }

    _model.tokens.add(operator);
    _model.rebuildExpression();
  }

  void _equals() {
    if (_model.tokens.isEmpty) return;

    if (_isOperatorToken(_model.tokens.last)) {
      if (!_model.inputEdited) return;
      _model.tokens.add(_model.currentInput);
    }

    if (_model.tokens.length < 3) return;
    if (_isOperatorToken(_model.tokens.last)) return;

    final result = _evaluateTokens(_model.tokens);

    if (result == null) {
      _model.tokens.clear();
      _model.display = 'Error';
      _model.expression = '';
      _model.currentInput = '0';
      _model.inputEdited = false;
      _model.justEvaluated = true;
      return;
    }

    final resultText = _format(result);

    _model.tokens.clear();
    _model.display = resultText;
    _model.currentInput = resultText;
    _model.expression = '';
    _model.inputEdited = true;
    _model.justEvaluated = true;
  }

  void _toggleSign() {
    if (_model.display == 'Error') return;

    final current = _model.currentInput;

    if (!_model.inputEdited) {
      _model.setCurrentInput('-0', edited: true);
      return;
    }

    if (current.startsWith('-')) {
      _model.setCurrentInput(current.substring(1), edited: true);
    } else {
      _model.setCurrentInput('-$current', edited: true);
    }
  }

  void _percent() {
    final value = double.tryParse(_model.currentInput);
    if (value == null) return;

    _model.setCurrentInput(_format(value / 100), edited: true);
  }

  double? _evaluateTokens(List<String> tokens) {
    final output = <String>[];
    final operators = <String>[];

    int precedence(String operator) {
      return operator == '*' || operator == '/' ? 2 : 1;
    }

    for (final token in tokens) {
      if (_isOperatorToken(token)) {
        while (operators.isNotEmpty &&
            precedence(operators.last) >= precedence(token)) {
          output.add(operators.removeLast());
        }

        operators.add(token);
      } else {
        final number = double.tryParse(token);
        if (number == null) return null;

        output.add(token);
      }
    }

    while (operators.isNotEmpty) {
      output.add(operators.removeLast());
    }

    final stack = <double>[];

    for (final token in output) {
      if (!_isOperatorToken(token)) {
        stack.add(double.parse(token));
        continue;
      }

      if (stack.length < 2) return null;

      final second = stack.removeLast();
      final first = stack.removeLast();

      switch (token) {
        case '+':
          stack.add(first + second);
          break;
        case '-':
          stack.add(first - second);
          break;
        case '*':
          stack.add(first * second);
          break;
        case '/':
          if (second == 0) return null;
          stack.add(first / second);
          break;
      }
    }

    if (stack.length != 1) return null;

    return stack.single;
  }

  bool _isDigit(String key) {
    return key.length == 1 &&
        key.codeUnitAt(0) >= 48 &&
        key.codeUnitAt(0) <= 57;
  }

  bool _isOperatorKey(String key) {
    return key == '+' || key == '−' || key == '×' || key == '÷';
  }

  bool _isOperatorToken(String token) {
    return token == '+' || token == '-' || token == '*' || token == '/';
  }

  String _mapOperator(String key) {
    switch (key) {
      case '−':
        return '-';
      case '×':
        return '*';
      case '÷':
        return '/';
      default:
        return key;
    }
  }

  String _format(double value) {
    var text = value.toStringAsPrecision(12);

    if (text.contains('e') || text.contains('E')) {
      return value.toString();
    }

    if (text.contains('.')) {
      text = text.replaceFirst(RegExp(r'\.?0+$'), '');
    }

    if (text == '-0') {
      text = '0';
    }

    return text;
  }
}
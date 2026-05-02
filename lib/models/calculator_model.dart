class CalculatorModel {
  String display = '0';
  String expression = '';

  String currentInput = '0';
  final List<String> tokens = [];

  bool inputEdited = false;
  bool justEvaluated = false;

  void resetAll() {
    display = '0';
    expression = '';
    currentInput = '0';
    tokens.clear();
    inputEdited = false;
    justEvaluated = false;
  }

  void setCurrentInput(String value, {bool edited = true}) {
    currentInput = value;
    display = value;
    inputEdited = edited;
    rebuildExpression();
  }

  void rebuildExpression() {
    String expr = tokens.map(_prettyToken).join(' ');

    if (inputEdited && (tokens.isEmpty || _isOperator(tokens.last))) {
      if (expr.isNotEmpty) expr += ' ';
      expr += currentInput;
    }

    expression = expr.trim();
  }

  static bool _isOperator(String token) {
    return token == '+' || token == '-' || token == '*' || token == '/';
  }

  static String _prettyToken(String token) {
    switch (token) {
      case '*':
        return '×';
      case '/':
        return '÷';
      case '-':
        return '−';
      default:
        return token;
    }
  }
}
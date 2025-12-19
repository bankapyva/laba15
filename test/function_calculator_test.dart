import 'package:flutter_test/flutter_test.dart';
import 'package:laba15/function_calculator.dart';

void main() {
  test('FunctionCalculator calculates y = (x + 3) * (4 - x)', () {
    final calculator = FunctionCalculator();

    expect(calculator.calculate(1), (1 + 3) * (4 - 1)); // 12
    expect(calculator.calculate(0), (0 + 3) * 4);       // 12
    expect(calculator.calculate(2), (2 + 3) * 2);       // 10
  });
}

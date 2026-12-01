import 'package:flutter_test/flutter_test.dart';
import 'package:wattwise/calculator.dart';

void main() {
  group('formulas', () {
    test('slide example: 1000 W x 4 h x 30 d = 120 kWh', () {
      final kwh = Calculator.energyKwh(watts: 1000, hoursPerDay: 4, days: 30);
      expect(kwh, 120);
      expect(Calculator.cost(kwh: kwh, pricePerKwh: 0.20), closeTo(24.0, 1e-9));
    });

    test('wireframe example: 1500 W x 5 h x 30 d = 225 kWh', () {
      expect(Calculator.energyKwh(watts: 1500, hoursPerDay: 5, days: 30), 225);
    });
  });

  group('validation', () {
    String? v(String? s, {double? max}) =>
        Calculator.validatePositive(s, label: 'Value', max: max);

    test('empty / null rejected', () {
      expect(v(''), isNotNull);
      expect(v('   '), isNotNull);
      expect(v(null), isNotNull);
    });
    test('non-numeric rejected', () {
      expect(v('abc'), isNotNull);
      expect(v('1.2.3'), isNotNull);
    });
    test('zero and negative rejected', () {
      expect(v('0'), isNotNull);
      expect(v('-5'), isNotNull);
    });
    test('valid values accepted (dot or comma decimal)', () {
      expect(v('1500'), isNull);
      expect(v('0.20'), isNull);
      expect(v('0,20'), isNull);
    });
    test('max enforced', () {
      expect(v('25', max: 24), isNotNull);
      expect(v('24', max: 24), isNull);
    });
  });
}

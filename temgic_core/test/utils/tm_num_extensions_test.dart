import 'package:flutter_test/flutter_test.dart';
import 'package:temgic_core/temgic_core.dart';

void main() {
  group('TmNumExtensions.toCurrency', () {
    test('formatea con signo de pesos, miles con punto y sin decimales', () {
      expect(17000.0.toCurrency(), r'$ 17.000');
      expect(1000000.toCurrency(), r'$ 1.000.000');
      expect(500.toCurrency(), r'$ 500');
    });

    test('soporta decimales', () {
      expect(17000.5.toCurrency(decimals: 2), r'$ 17.000,50');
    });

    test('soporta negativos (signo antes del símbolo)', () {
      expect((-1500).toCurrency(), r'-$ 1.500');
    });

    test('soporta símbolo personalizado y sin símbolo', () {
      expect(17000.toCurrency(symbol: 'COP'), 'COP 17.000');
      expect(17000.toCurrency(symbol: 'COP', symbolAtEnd: true), '17.000 COP');
      expect(17000.toCurrency(symbol: ''), '17.000');
    });
  });
}

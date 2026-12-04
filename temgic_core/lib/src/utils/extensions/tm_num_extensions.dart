/// Utilidades de formato para números.
extension TmNumExtensions on num {
  /// Formatea el número como moneda simple, sin dependencias externas.
  ///
  /// Por defecto usa el signo de pesos (`$`), punto como separador de miles y
  /// sin decimales: `17000.0.toCurrency()` -> `"$ 17.000"`.
  ///
  /// Para monedas con centavos: `17000.5.toCurrency(decimals: 2)` ->
  /// `"$ 17.000,50"`. Para otra moneda/símbolo, usa [symbol] o deja
  /// `symbol: ''` para no mostrar ninguno.
  String toCurrency({
    String symbol = r'$',
    bool symbolAtEnd = false,
    String thousandsSeparator = '.',
    String decimalSeparator = ',',
    int decimals = 0,
  }) {
    final negative = this < 0;
    final parts = abs().toStringAsFixed(decimals).split('.');
    final digits = parts.first;

    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write(thousandsSeparator);
      }
      buffer.write(digits[i]);
    }

    var result = buffer.toString();
    if (decimals > 0 && parts.length > 1) {
      result = '$result$decimalSeparator${parts[1]}';
    }
    if (symbol.isNotEmpty) {
      result = symbolAtEnd ? '$result $symbol' : '$symbol $result';
    }
    return negative ? '-$result' : result;
  }
}

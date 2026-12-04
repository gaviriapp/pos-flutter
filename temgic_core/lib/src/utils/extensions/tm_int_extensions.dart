/// Useful `int` helpers.
extension TmIntExtensions on int {
  bool get isOdd => this % 2 != 0;

  bool get isPositive => this > 0;

  bool get isNegative => this < 0;

  bool get isZero => this == 0;

  int get absolute => abs();

  bool isBetween(int min, int max) => this >= min && this <= max;

  /// Example: `75.toPercentage()` -> `"75%"`.
  String toPercentage({int decimals = 0}) => '${toStringAsFixed(decimals)}%';
}

/// `null`-safe `int` helpers.
extension TmNullableIntExtensions on int? {
  bool get isNullOrZero => this == null || this == 0;

  int get orZero => this ?? 0;

  int orDefault(int defaultValue) => this ?? defaultValue;

  bool get isEven => this?.isEven ?? false;

  bool get isOdd => this?.isOdd ?? false;

  bool get isPositive => this?.isPositive ?? false;

  bool get isNegative => this?.isNegative ?? false;
}

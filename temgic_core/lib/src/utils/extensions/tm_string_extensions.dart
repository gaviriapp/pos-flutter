/// Useful `String` helpers.
extension TmStringExtensions on String {
  bool get isBlank => trim().isEmpty;

  /// Example: `"hello"` -> `"Hello"`.
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  /// Example: `"hello world"` -> `"Hello World"`.
  String get capitalizeWords {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  String get removeWhitespace => replaceAll(RegExp(r'\s+'), '');

  bool get isNumeric => RegExp(r'^[0-9]+$').hasMatch(this);

  bool get isAlpha => RegExp(r'^[a-zA-Z]+$').hasMatch(this);

  bool get isAlphanumeric => RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);

  /// Example: `"hello"` -> `"olleh"`.
  String get reverse => split('').reversed.join();

  String get removeHtmlTags => replaceAll(RegExp('<[^>]*>'), '');

  bool get isValidUrl {
    final urlRegex = RegExp(r'^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$');
    return urlRegex.hasMatch(this);
  }
}

/// `null`-safe `String` helpers.
extension TmNullableStringExtensions on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;

  bool get isNullOrBlank => this == null || this!.isBlank;

  bool get isNotNullOrBlank => !isNullOrBlank;

  String? get capitalize => (this == null || this!.isEmpty) ? this : this!.capitalize;

  String? get capitalizeWords => this?.capitalizeWords;

  String? get removeWhitespace => this?.removeWhitespace;

  bool get isNumeric => this?.isNumeric ?? false;

  bool get isAlpha => this?.isAlpha ?? false;

  bool get isAlphanumeric => this?.isAlphanumeric ?? false;

  String? get reverse => this?.reverse;

  String? get removeHtmlTags => this?.removeHtmlTags;

  bool get isValidUrl => this?.isValidUrl ?? false;
}

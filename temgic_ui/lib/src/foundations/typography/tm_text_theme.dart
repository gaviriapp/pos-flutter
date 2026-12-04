import 'package:flutter/material.dart';

import 'tm_font_weights.dart';

/// Escala tipográfica configurable de TEMGIC UI.
///
/// Define los estilos (tamaño, peso, altura de línea) **sin color ni familia
/// fija**: los componentes aplican el color del tema con `copyWith` y la app
/// define su fuente pasando `fontFamily` a `TmTheme.light()/dark()`.
///
/// La app agrega la fuente en su `pubspec.yaml` (sección `fonts:`) y le dice
/// al design system la familia, por ejemplo `fontFamily: 'Lexend'`.
@immutable
class TmTextTheme {
  const TmTextTheme({
    required this.display,
    required this.headingXL,
    required this.headingLG,
    required this.subheadingLG,
    required this.subheadingSM,
    required this.bodySemiBold,
    required this.bodyMedium,
    required this.bodyRegular,
    required this.bodySM,
    required this.bodySMMedium,
    required this.label,
    required this.labelRegular,
  });

  /// Display - 48px, Bold
  final TextStyle display;

  /// Heading XL - 32px, Bold
  final TextStyle headingXL;

  /// Heading LG - 24px, SemiBold
  final TextStyle headingLG;

  /// Subheading LG - 20px, SemiBold
  final TextStyle subheadingLG;

  /// Subheading SM - 18px, Medium
  final TextStyle subheadingSM;

  /// Body SemiBold - 16px, SemiBold
  final TextStyle bodySemiBold;

  /// Body Medium - 16px, Medium
  final TextStyle bodyMedium;

  /// Body Regular - 16px, Regular
  final TextStyle bodyRegular;

  /// Body SM - 14px, Regular
  final TextStyle bodySM;

  /// Body SM Medium - 14px, Medium
  final TextStyle bodySMMedium;

  /// Label - 12px, Medium
  final TextStyle label;

  /// Label Regular - 12px, Regular
  final TextStyle labelRegular;

  /// Escala por defecto del design system.
  ///
  /// Si [fontFamily] es null, se usa la fuente por defecto de la plataforma.
  factory TmTextTheme.defaults({String? fontFamily}) {
    TextStyle style({required double fontSize, required FontWeight fontWeight, required double height}) {
      return TextStyle(fontFamily: fontFamily, fontSize: fontSize, fontWeight: fontWeight, height: height);
    }

    return TmTextTheme(
      display: style(fontSize: 48, fontWeight: TmFontWeights.bold, height: 1.2),
      headingXL: style(fontSize: 32, fontWeight: TmFontWeights.bold, height: 1.25),
      headingLG: style(fontSize: 24, fontWeight: TmFontWeights.semiBold, height: 1.3),
      subheadingLG: style(fontSize: 20, fontWeight: TmFontWeights.semiBold, height: 1.4),
      subheadingSM: style(fontSize: 18, fontWeight: TmFontWeights.medium, height: 1.4),
      bodySemiBold: style(fontSize: 16, fontWeight: TmFontWeights.semiBold, height: 1.5),
      bodyMedium: style(fontSize: 16, fontWeight: TmFontWeights.medium, height: 1.5),
      bodyRegular: style(fontSize: 16, fontWeight: TmFontWeights.regular, height: 1.5),
      bodySM: style(fontSize: 14, fontWeight: TmFontWeights.regular, height: 1.5),
      bodySMMedium: style(fontSize: 14, fontWeight: TmFontWeights.medium, height: 1.5),
      label: style(fontSize: 12, fontWeight: TmFontWeights.medium, height: 1.5),
      labelRegular: style(fontSize: 12, fontWeight: TmFontWeights.regular, height: 1.5),
    );
  }

  /// Crea una copia con los estilos indicados reemplazados.
  TmTextTheme copyWith({
    TextStyle? display,
    TextStyle? headingXL,
    TextStyle? headingLG,
    TextStyle? subheadingLG,
    TextStyle? subheadingSM,
    TextStyle? bodySemiBold,
    TextStyle? bodyMedium,
    TextStyle? bodyRegular,
    TextStyle? bodySM,
    TextStyle? bodySMMedium,
    TextStyle? label,
    TextStyle? labelRegular,
  }) {
    return TmTextTheme(
      display: display ?? this.display,
      headingXL: headingXL ?? this.headingXL,
      headingLG: headingLG ?? this.headingLG,
      subheadingLG: subheadingLG ?? this.subheadingLG,
      subheadingSM: subheadingSM ?? this.subheadingSM,
      bodySemiBold: bodySemiBold ?? this.bodySemiBold,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodyRegular: bodyRegular ?? this.bodyRegular,
      bodySM: bodySM ?? this.bodySM,
      bodySMMedium: bodySMMedium ?? this.bodySMMedium,
      label: label ?? this.label,
      labelRegular: labelRegular ?? this.labelRegular,
    );
  }

  /// Interpola dos escalas (usado por `ThemeData.lerp` al cambiar de tema).
  static TmTextTheme lerp(TmTextTheme a, TmTextTheme b, double t) {
    if (identical(a, b)) {
      return a;
    }
    return TmTextTheme(
      display: TextStyle.lerp(a.display, b.display, t)!,
      headingXL: TextStyle.lerp(a.headingXL, b.headingXL, t)!,
      headingLG: TextStyle.lerp(a.headingLG, b.headingLG, t)!,
      subheadingLG: TextStyle.lerp(a.subheadingLG, b.subheadingLG, t)!,
      subheadingSM: TextStyle.lerp(a.subheadingSM, b.subheadingSM, t)!,
      bodySemiBold: TextStyle.lerp(a.bodySemiBold, b.bodySemiBold, t)!,
      bodyMedium: TextStyle.lerp(a.bodyMedium, b.bodyMedium, t)!,
      bodyRegular: TextStyle.lerp(a.bodyRegular, b.bodyRegular, t)!,
      bodySM: TextStyle.lerp(a.bodySM, b.bodySM, t)!,
      bodySMMedium: TextStyle.lerp(a.bodySMMedium, b.bodySMMedium, t)!,
      label: TextStyle.lerp(a.label, b.label, t)!,
      labelRegular: TextStyle.lerp(a.labelRegular, b.labelRegular, t)!,
    );
  }
}

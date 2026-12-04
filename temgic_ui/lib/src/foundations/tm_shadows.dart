import 'package:flutter/material.dart';

/// Sistema de sombras de TEMGIC UI.
///
/// Forma parte del tema porque en dark mode las sombras necesitan más
/// intensidad para ser visibles. La app puede sobreescribir el set completo
/// con `TmTheme.light(shadows: ...)`.
@immutable
class TmShadows {
  const TmShadows({required this.sm, required this.md, required this.lg});

  /// Sombra pequeña (cards sutiles, dropdowns)
  final List<BoxShadow> sm;

  /// Sombra mediana (cards elevadas, popovers)
  final List<BoxShadow> md;

  /// Sombra grande (modals, overlays)
  final List<BoxShadow> lg;

  /// Sombras para tema claro.
  factory TmShadows.light() => const TmShadows(
    sm: [BoxShadow(color: Color(0x14000000), blurRadius: 4, offset: Offset(0, 1))],
    md: [BoxShadow(color: Color(0x1F000000), blurRadius: 8, offset: Offset(0, 2))],
    lg: [BoxShadow(color: Color(0x29000000), blurRadius: 16, offset: Offset(0, 4))],
  );

  /// Sombras para tema oscuro (mayor intensidad).
  factory TmShadows.dark() => const TmShadows(
    sm: [BoxShadow(color: Color(0x40000000), blurRadius: 4, offset: Offset(0, 1))],
    md: [BoxShadow(color: Color(0x59000000), blurRadius: 8, offset: Offset(0, 2))],
    lg: [BoxShadow(color: Color(0x73000000), blurRadius: 16, offset: Offset(0, 4))],
  );

  /// Crea una copia con las sombras indicadas reemplazadas.
  TmShadows copyWith({List<BoxShadow>? sm, List<BoxShadow>? md, List<BoxShadow>? lg}) {
    return TmShadows(sm: sm ?? this.sm, md: md ?? this.md, lg: lg ?? this.lg);
  }

  /// Interpola dos sets de sombras (usado por `ThemeData.lerp`).
  static TmShadows lerp(TmShadows a, TmShadows b, double t) {
    if (identical(a, b)) {
      return a;
    }
    return TmShadows(
      sm: BoxShadow.lerpList(a.sm, b.sm, t)!,
      md: BoxShadow.lerpList(a.md, b.md, t)!,
      lg: BoxShadow.lerpList(a.lg, b.lg, t)!,
    );
  }
}

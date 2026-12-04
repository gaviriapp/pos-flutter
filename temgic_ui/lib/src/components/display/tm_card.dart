import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';

/// Variantes visuales de [TmCard].
enum TmCardVariant {
  /// Superficie con sombra sutil
  elevated,

  /// Superficie con borde
  outlined,

  /// Fondo alternativo sin borde ni sombra
  filled,
}

/// Tarjeta de TEMGIC UI para agrupar contenido.
///
/// ## Ejemplo:
/// ```dart
/// TmCard(
///   onTap: () {},
///   child: Column(children: [Text('Título'), Text('Contenido')]),
/// )
/// ```
class TmCard extends StatelessWidget {
  /// Contenido de la tarjeta
  final Widget child;

  /// Variante visual
  final TmCardVariant variant;

  /// Padding interno
  final EdgeInsetsGeometry padding;

  /// Callback al tocar (agrega ink)
  final VoidCallback? onTap;

  /// Ancho de la tarjeta
  final double? width;

  /// Alto de la tarjeta
  final double? height;

  /// Radio de las esquinas
  final double radius;

  /// Si la tarjeta está seleccionada (borde `primary` + sombra)
  final bool selected;

  const TmCard({
    super.key,
    required this.child,
    this.variant = TmCardVariant.elevated,
    this.padding = const EdgeInsets.all(TmSpacing.md),
    this.onTap,
    this.width,
    this.height,
    this.radius = TmRadius.md,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final Color background;
    final Color? borderColor;
    final List<BoxShadow>? shadow;

    switch (variant) {
      case TmCardVariant.elevated:
        background = colors.surface;
        borderColor = null;
        shadow = tm.shadows.sm;
      case TmCardVariant.outlined:
        background = colors.surface;
        borderColor = colors.border;
        shadow = null;
      case TmCardVariant.filled:
        background = colors.surfaceVariant;
        borderColor = null;
        shadow = null;
    }

    final content = Padding(padding: padding, child: child);

    final effectiveBorder = selected
        ? Border.all(color: colors.primary, width: 2)
        : (borderColor == null ? null : Border.all(color: borderColor));
    final effectiveShadow = selected ? tm.shadows.md : shadow;

    return Container(
      width: width,
      height: height,
      clipBehavior: onTap != null ? Clip.antiAlias : Clip.none,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius),
        border: effectiveBorder,
        boxShadow: effectiveShadow,
      ),
      child: onTap == null
          ? content
          : Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: onTap, child: content),
            ),
    );
  }
}

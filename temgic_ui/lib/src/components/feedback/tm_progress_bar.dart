import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';

/// Barra de progreso lineal de TEMGIC UI.
///
/// ## Ejemplos:
/// ```dart
/// TmProgressBar(value: 0.6) // determinate
/// TmProgressBar()           // indeterminate
/// ```
class TmProgressBar extends StatelessWidget {
  /// Progreso entre 0.0 y 1.0 (null = indeterminado)
  final double? value;

  /// Alto de la barra
  final double height;

  /// Color de la barra (por defecto `primary`)
  final Color? color;

  /// Color del track (por defecto `surfaceVariant`)
  final Color? backgroundColor;

  const TmProgressBar({super.key, this.value, this.height = 6, this.color, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return SizedBox(
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(TmRadius.full),
        child: LinearProgressIndicator(
          value: value,
          minHeight: height,
          color: color ?? tm.colors.primary,
          backgroundColor: backgroundColor ?? tm.colors.surfaceVariant,
        ),
      ),
    );
  }
}

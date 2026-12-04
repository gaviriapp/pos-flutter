import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';

/// Línea punteada de TEMGIC UI (perforación de ticket).
///
/// Simula la perforación "cortar aquí" de un recibo: una línea horizontal de
/// guiones. Úsala dentro de `TmTicketCard` para separar secciones (ej. antes
/// del total).
///
/// ## Ejemplo:
/// ```dart
/// TmPerforatedDivider(dashWidth: 6, dashGap: 4)
/// ```
class TmPerforatedDivider extends StatelessWidget {
  /// Ancho de cada guion
  final double dashWidth;

  /// Espacio entre guiones
  final double dashGap;

  /// Grosor de la línea
  final double thickness;

  /// Color (default `border`)
  final Color? color;

  const TmPerforatedDivider({super.key, this.dashWidth = 6, this.dashGap = 4, this.thickness = 1, this.color});

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return CustomPaint(
      size: Size(double.infinity, thickness),
      painter: _TmPerforatedPainter(
        color: color ?? colors.border,
        dashWidth: dashWidth,
        dashGap: dashGap,
        thickness: thickness,
      ),
    );
  }
}

class _TmPerforatedPainter extends CustomPainter {
  const _TmPerforatedPainter({
    required this.color,
    required this.dashWidth,
    required this.dashGap,
    required this.thickness,
  });

  final Color color;
  final double dashWidth;
  final double dashGap;
  final double thickness;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.round;

    final y = size.height / 2;
    var x = 0.0;

    while (x < size.width) {
      final end = math.min(x + dashWidth, size.width);
      canvas.drawLine(Offset(x, y), Offset(end, y), paint);
      x = end + dashGap;
    }
  }

  @override
  bool shouldRepaint(_TmPerforatedPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashGap != dashGap ||
        oldDelegate.thickness != thickness;
  }
}

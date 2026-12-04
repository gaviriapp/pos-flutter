import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';

/// Forma del borde inferior de [TmTicketCard].
enum TmTicketEdge {
  /// Puntas triangulares (papel de impresora arrancado)
  zigzag,

  /// Muescas semicirculares (tipo ticket de cine)
  scalloped,
}

/// Card tipo ticket de TEMGIC UI (cascarón).
///
/// Card con borde inferior en puntas o muescas, como un ticket de impresora.
/// Solo es el cascarón: el contenido se pasa directo. Para separar secciones
/// usa `TmPerforatedDivider`.
///
/// ## Ejemplo:
/// ```dart
/// TmTicketCard(
///   child: Column(
///     children: [
///       Text('Order Summary'),
///       TmPerforatedDivider(),
///       Text('Total \$18.000'),
///     ],
///   ),
/// )
/// ```
class TmTicketCard extends StatelessWidget {
  /// Contenido del ticket
  final Widget child;

  /// Padding del contenido (se le suma [toothHeight] abajo)
  final EdgeInsetsGeometry padding;

  /// Forma del borde inferior
  final TmTicketEdge edge;

  /// Alto de las puntas/muescas
  final double toothHeight;

  /// Ancho de cada punta/muesca
  final double toothWidth;

  /// Radio de las esquinas superiores
  final double radius;

  /// Color de fondo (default `surface`)
  final Color? color;

  /// Color del borde (default `border`)
  final Color? borderColor;

  /// Si dibuja una sombra sutil
  final bool showShadow;

  const TmTicketCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(TmSpacing.md),
    this.edge = TmTicketEdge.zigzag,
    this.toothHeight = 8,
    this.toothWidth = 12,
    this.radius = TmRadius.lg,
    this.color,
    this.borderColor,
    this.showShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    final resolvedPadding = padding.resolve(Directionality.of(context));
    final contentPadding = resolvedPadding.copyWith(bottom: resolvedPadding.bottom + toothHeight);

    return CustomPaint(
      painter: _TmTicketPainter(
        edge: edge,
        toothHeight: toothHeight,
        toothWidth: toothWidth,
        radius: radius,
        color: color ?? colors.surface,
        borderColor: borderColor ?? colors.border,
        shadow: showShadow ? tm.shadows.sm : null,
      ),
      child: Padding(padding: contentPadding, child: child),
    );
  }
}

class _TmTicketPainter extends CustomPainter {
  const _TmTicketPainter({
    required this.edge,
    required this.toothHeight,
    required this.toothWidth,
    required this.radius,
    required this.color,
    required this.borderColor,
    required this.shadow,
  });

  final TmTicketEdge edge;
  final double toothHeight;
  final double toothWidth;
  final double radius;
  final Color color;
  final Color borderColor;
  final List<BoxShadow>? shadow;

  @override
  void paint(Canvas canvas, Size size) {
    final path = _buildPath(size);

    final shadowValue = (shadow != null && shadow!.isNotEmpty) ? shadow!.first : null;
    if (shadowValue != null) {
      canvas.drawPath(
        path.shift(Offset(0, shadowValue.offset.dy)),
        Paint()
          ..color = shadowValue.color
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, shadowValue.blurRadius / 2),
      );
    }

    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(
      path,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  Path _buildPath(Size size) {
    final width = size.width;
    final height = size.height;
    final corner = math.min(radius, math.min(width / 2, height / 2));
    final count = math.max(1, (width / math.max(toothWidth, 1)).round());
    final step = width / count;

    final path = Path()
      ..moveTo(0, corner)
      ..quadraticBezierTo(0, 0, corner, 0)
      ..lineTo(width - corner, 0)
      ..quadraticBezierTo(width, 0, width, corner);

    if (edge == TmTicketEdge.zigzag) {
      final baseY = height - toothHeight;
      path.lineTo(width, baseY);

      for (var i = 0; i < count; i++) {
        final startX = width - i * step;
        path
          ..lineTo(startX - step / 2, height)
          ..lineTo(startX - step, baseY);
      }
    } else {
      final notchRadius = math.min(toothHeight, step / 2);
      path.lineTo(width, height);

      for (var i = 0; i < count; i++) {
        final centerX = width - (i + 0.5) * step;
        path.lineTo(centerX + notchRadius, height);
        path.arcTo(Rect.fromCircle(center: Offset(centerX, height), radius: notchRadius), 0, -math.pi, false);
      }

      path.lineTo(0, height);
    }

    return path..close();
  }

  @override
  bool shouldRepaint(_TmTicketPainter oldDelegate) {
    return oldDelegate.edge != edge ||
        oldDelegate.toothHeight != toothHeight ||
        oldDelegate.toothWidth != toothWidth ||
        oldDelegate.radius != radius ||
        oldDelegate.color != color ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.shadow != shadow;
  }
}

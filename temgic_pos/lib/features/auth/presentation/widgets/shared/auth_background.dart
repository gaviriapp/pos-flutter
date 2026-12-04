import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Fondo decorativo compartido por login y registro.
class AuthBackground extends StatelessWidget {
  /// Crea el fondo.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return CustomPaint(
      painter: _AuthBackgroundPainter(
        topWaveColor: colors.primary.withValues(alpha: 0.035),
        bottomWaveColor: colors.primary.withValues(alpha: 0.05),
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _AuthBackgroundPainter extends CustomPainter {
  const new({required this.topWaveColor, required this.bottomWaveColor});

  final Color topWaveColor;
  final Color bottomWaveColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    final topWave = Path()
      ..moveTo(0, size.height * 0.12)
      ..cubicTo(
        size.width * 0.18,
        size.height * 0.02,
        size.width * 0.3,
        size.height * 0.28,
        size.width * 0.52,
        size.height * 0.18,
      )
      ..cubicTo(
        size.width * 0.72,
        size.height * 0.08,
        size.width * 0.84,
        size.height * 0.28,
        size.width,
        size.height * 0.16,
      )
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();
    canvas.drawPath(topWave, paint..color = topWaveColor);

    final bottomWave = Path()
      ..moveTo(0, size.height * 0.72)
      ..cubicTo(
        size.width * 0.18,
        size.height * 0.58,
        size.width * 0.36,
        size.height * 0.88,
        size.width * 0.58,
        size.height * 0.76,
      )
      ..cubicTo(
        size.width * 0.78,
        size.height * 0.65,
        size.width * 0.88,
        size.height * 0.84,
        size.width,
        size.height * 0.74,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(bottomWave, paint..color = bottomWaveColor);
  }

  @override
  bool shouldRepaint(covariant _AuthBackgroundPainter oldDelegate) {
    return oldDelegate.topWaveColor != topWaveColor || oldDelegate.bottomWaveColor != bottomWaveColor;
  }
}

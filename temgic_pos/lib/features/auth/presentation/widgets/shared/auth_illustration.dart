import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Ilustración compartida por login y registro.
class AuthIllustration extends StatelessWidget {
  /// Crea la ilustración.
  const new({this.assetPath = 'assets/images/login_storefront.webp', this.imageWidth = 280, super.key});

  /// Asset de la ilustración.
  final String assetPath;

  /// Ancho de la imagen.
  final double imageWidth;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Padding(
      padding: const EdgeInsets.all(TmSpacing.md),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: imageWidth * 0.93,
              height: imageWidth * 0.93,
              decoration: BoxDecoration(color: colors.primarySubtle, shape: BoxShape.circle),
            ),
            Positioned(
              bottom: 22,
              child: Container(
                width: imageWidth * 0.79,
                height: 18,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(TmRadius.full),
                ),
              ),
            ),
            Image.asset(assetPath, width: imageWidth, fit: BoxFit.contain),
          ],
        ),
      ),
    );
  }
}

import 'dart:ui';
import 'package:flutter/material.dart';
import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_spacing.dart';

/// Overlay de carga que cubre toda la pantalla con un indicador de progreso.
///
/// Este componente se usa típicamente dentro de un [Stack] para mostrar
/// un estado de carga sobre el contenido principal.
///
/// ## Características:
/// - Overlay semi-transparente (personalizable)
/// - Efecto blur opcional (más costoso en performance)
/// - CircularProgressIndicator centrado
/// - Mensaje de texto opcional
/// - Usa colores semánticos del design system
///
/// ## Ejemplos:
///
/// ```dart
/// // Uso básico en Stack
/// Stack(
///   children: [
///     MyContent(),
///     if (isLoading)
///       TmLoadingOverlay(),
///   ],
/// )
///
/// // Con blur y mensaje
/// TmLoadingOverlay(
///   useBlur: true,
///   message: 'Cargando datos...',
/// )
///
/// // Personalizado
/// TmLoadingOverlay(
///   overlayColor: Colors.white,
///   overlayOpacity: 0.8,
///   progressColor: Colors.blue,
/// )
/// ```
class TmLoadingOverlay extends StatelessWidget {
  /// Si es true, aplica efecto blur al contenido detrás del overlay.
  ///
  /// **Nota:** El blur es más costoso en performance.
  /// Usar solo cuando sea necesario.
  final bool useBlur;

  /// Color del overlay de fondo.
  final Color overlayColor;

  /// Opacidad del overlay (0.0 a 1.0).
  final double overlayOpacity;

  /// Color del CircularProgressIndicator.
  ///
  /// Si es null, usa el color primario del tema.
  final Color? progressColor;

  /// Mensaje de texto opcional que se muestra debajo del indicador.
  final String? message;

  /// Radio del blur en píxeles.
  ///
  /// Solo se aplica si [useBlur] es true.
  final double blurRadius;

  const TmLoadingOverlay({
    super.key,
    this.useBlur = false,
    this.overlayColor = Colors.black,
    this.overlayOpacity = 0.5,
    this.progressColor,
    this.message,
    this.blurRadius = 10.0,
  }) : assert(overlayOpacity >= 0.0 && overlayOpacity <= 1.0, 'overlayOpacity debe estar entre 0.0 y 1.0');

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final effectiveProgressColor = progressColor ?? tm.colors.primary;

    final content = Container(
      color: overlayColor.withValues(alpha: overlayOpacity),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(effectiveProgressColor),
              strokeWidth: 3.0,
            ),
            if (message != null) ...[
              SizedBox(height: TmSpacing.md),
              Text(
                message!,
                style: tm.textTheme.bodyMedium.copyWith(
                  color: overlayColor.computeLuminance() > 0.5 ? tm.colors.textPrimary : tm.colors.textOnDark,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );

    if (!useBlur) {
      return content;
    }

    // Con blur
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurRadius, sigmaY: blurRadius),
        child: content,
      ),
    );
  }
}

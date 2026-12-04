import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';

/// Tamaños de [TmLoading].
enum TmLoadingSize { small, medium, large }

/// Indicador de carga inline de TEMGIC UI (spinner + mensaje opcional).
///
/// Para pantalla completa usa `TmLoadingOverlay`.
///
/// ## Ejemplo:
/// ```dart
/// TmLoading(message: 'Cargando datos...')
/// ```
class TmLoading extends StatelessWidget {
  /// Mensaje opcional debajo del spinner
  final String? message;

  /// Tamaño del spinner
  final TmLoadingSize size;

  /// Color del spinner (por defecto `primary`)
  final Color? color;

  const TmLoading({super.key, this.message, this.size = TmLoadingSize.medium, this.color});

  double get _spinnerSize => switch (size) {
    TmLoadingSize.small => TmSizes.iconSm,
    TmLoadingSize.medium => TmSizes.iconXl,
    TmLoadingSize.large => 48,
  };

  double get _strokeWidth => switch (size) {
    TmLoadingSize.small => 2,
    TmLoadingSize.medium => 3,
    TmLoadingSize.large => 4,
  };

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: _spinnerSize,
          height: _spinnerSize,
          child: CircularProgressIndicator(strokeWidth: _strokeWidth, color: color ?? tm.colors.primary),
        ),
        if (message != null) ...[
          const SizedBox(height: TmSpacing.sm),
          Text(
            message!,
            textAlign: TextAlign.center,
            style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
          ),
        ],
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import 'models/tm_button_types.dart';
import 'tm_button_style.dart';

/// Forma de [TmIconButton].
enum TmIconButtonShape {
  /// Circular (default).
  circle,

  /// Cuadrado con bordes redondeados.
  square,
}

/// Botón de ícono de TEMGIC UI.
///
/// Comparte variantes, tamaños y estados con [TmButton]. La variante por
/// defecto es [TmButtonVariant.ghost], ideal para acciones secundarias en
/// barras y listas. La forma por defecto es [TmIconButtonShape.circle].
///
/// ## Ejemplos:
///
/// ```dart
/// TmIconButton(
///   icon: Icons.add,
///   tooltip: 'Agregar',
///   onPressed: () {},
/// )
///
/// TmIconButton(
///   icon: Icons.add,
///   variant: TmButtonVariant.primary,
///   shape: TmIconButtonShape.square,
///   onPressed: () {},
/// )
/// ```
class TmIconButton extends StatelessWidget {
  /// Ícono a mostrar
  final IconData icon;

  /// Variante visual del botón
  final TmButtonVariant variant;

  /// Tamaño del botón
  final TmButtonSize size;

  /// Forma del botón
  final TmIconButtonShape shape;

  /// Radio de las esquinas (solo [TmIconButtonShape.square]).
  final double borderRadius;

  /// Callback al presionar. Si es null, el botón está deshabilitado.
  final VoidCallback? onPressed;

  /// Tooltip opcional (recomendado para accesibilidad)
  final String? tooltip;

  /// Si es true muestra un spinner y bloquea el tap
  final bool loading;

  const TmIconButton({
    super.key,
    required this.icon,
    this.variant = TmButtonVariant.ghost,
    this.size = TmButtonSize.medium,
    this.shape = TmIconButtonShape.circle,
    this.borderRadius = TmRadius.sm,
    this.onPressed,
    this.tooltip,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final isEnabled = onPressed != null && !loading;
    final foreground = onPressed == null ? tm.colors.textDisabled : TmButtonStyle.foregroundFor(tm, variant);

    final style = TmButtonStyle.build(
      tm: tm,
      variant: variant,
      size: size,
      loading: loading,
      circular: shape == TmIconButtonShape.circle,
      radius: borderRadius,
      padding: EdgeInsets.zero,
    );

    final Widget child = loading
        ? SizedBox(
            width: size.iconSize,
            height: size.iconSize,
            child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
          )
        : Icon(icon, size: size.iconSize, color: foreground);

    final button = switch (variant) {
      TmButtonVariant.primary ||
      TmButtonVariant.secondary ||
      TmButtonVariant.danger => ElevatedButton(onPressed: isEnabled ? onPressed : null, style: style, child: child),
      TmButtonVariant.outlined => OutlinedButton(onPressed: isEnabled ? onPressed : null, style: style, child: child),
      TmButtonVariant.ghost => TextButton(onPressed: isEnabled ? onPressed : null, style: style, child: child),
    };

    final sizedButton = SizedBox(width: size.height, height: size.height, child: button);

    if (tooltip == null) {
      return sizedButton;
    }

    return Tooltip(message: tooltip!, child: sizedButton);
  }
}

import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import 'models/tm_button_types.dart';
import 'tm_button_style.dart';

/// Botón de TEMGIC UI.
///
/// Un solo componente con variantes y tamaños del design system:
/// - Variantes: [TmButtonVariant.primary], `secondary`, `outlined`, `ghost`
///   y `danger`.
/// - Tamaños: [TmButtonSize.small] (36), `medium` (48) y `large` (56).
/// - Estados: normal, hover, pressed, disabled y [loading].
///
/// Los colores salen del tema activo (`TmTheme.of(context)`), por lo que cada
/// app los personaliza con su `TmColorScheme`.
///
/// ## Ejemplos:
///
/// ```dart
/// TmButton(
///   label: 'Guardar',
///   onPressed: () {},
/// )
///
/// TmButton(
///   label: 'Eliminar',
///   variant: TmButtonVariant.danger,
///   size: TmButtonSize.small,
///   onPressed: () {},
/// )
///
/// TmButton(
///   label: 'Guardando...',
///   loading: true,
///   onPressed: () {},
/// )
/// ```
class TmButton extends StatelessWidget {
  /// Texto del botón
  final String label;

  /// Variante visual del botón
  final TmButtonVariant variant;

  /// Tamaño del botón
  final TmButtonSize size;

  /// Callback al presionar. Si es null, el botón está deshabilitado.
  final VoidCallback? onPressed;

  /// Si es true muestra un spinner, bloquea el tap y conserva el tamaño
  final bool loading;

  /// Ícono opcional al inicio del label
  final Widget? prefixIcon;

  /// Ícono opcional al final del label
  final Widget? suffixIcon;

  /// Ancho del botón (null se ajusta al contenido, `double.infinity` lo
  /// expande al 100%).
  final double? width;

  /// Radio de las esquinas.
  final double borderRadius;

  const TmButton({
    super.key,
    required this.label,
    this.variant = TmButtonVariant.primary,
    this.size = TmButtonSize.medium,
    this.onPressed,
    this.loading = false,
    this.prefixIcon,
    this.suffixIcon,
    this.width,
    this.borderRadius = TmRadius.sm,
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
      circular: false,
      radius: borderRadius,
      padding: EdgeInsets.symmetric(horizontal: size.horizontalPadding),
    );

    final child = _buildContent(tm, foreground);

    final button = switch (variant) {
      TmButtonVariant.primary ||
      TmButtonVariant.secondary ||
      TmButtonVariant.danger => ElevatedButton(onPressed: isEnabled ? onPressed : null, style: style, child: child),
      TmButtonVariant.outlined => OutlinedButton(onPressed: isEnabled ? onPressed : null, style: style, child: child),
      TmButtonVariant.ghost => TextButton(onPressed: isEnabled ? onPressed : null, style: style, child: child),
    };

    return SizedBox(width: width, height: size.height, child: button);
  }

  Widget _buildContent(TmThemeData tm, Color foreground) {
    final labelStyle = size.textStyle(tm.textTheme).copyWith(color: foreground);

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (prefixIcon != null) ...[
          IconTheme(
            data: IconThemeData(color: foreground, size: size.iconSize),
            child: prefixIcon!,
          ),
          const SizedBox(width: TmSpacing.xs),
        ],
        Flexible(
          child: Text(label, style: labelStyle, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis),
        ),
        if (suffixIcon != null) ...[
          const SizedBox(width: TmSpacing.xs),
          IconTheme(
            data: IconThemeData(color: foreground, size: size.iconSize),
            child: suffixIcon!,
          ),
        ],
      ],
    );

    if (!loading) {
      return content;
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        Opacity(opacity: 0, child: content),
        SizedBox(
          width: size.iconSize,
          height: size.iconSize,
          child: CircularProgressIndicator(strokeWidth: 2, color: foreground),
        ),
      ],
    );
  }
}

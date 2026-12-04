import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';
import '../buttons/models/tm_button_types.dart';
import '../buttons/tm_icon_button.dart';

/// Variantes visuales de [TmQuantitySelector].
enum TmQuantitySelectorVariant {
  /// Contenedor con borde y botones circulares `ghost`.
  outlined,

  /// Sin contenedor; botones cuadrados con el color primario del tema.
  solid,

  /// Cápsula con el color primario y botones circulares claros.
  pill,
}

/// Selector de cantidad de TEMGIC UI (botones `-` / `+`).
///
/// Es una pieza **puramente visual y controlada**: recibe [value] y notifica
/// con [onChanged]. `TmQuantityInput` (formularios) lo reutiliza con distintas
/// [variant].
///
/// La variante [TmQuantitySelectorVariant.pill] es una cápsula unificada:
/// botones circulares con [onColor] sobre el fondo [color] y el contador al
/// centro.
///
/// ## Ejemplo:
/// ```dart
/// TmQuantitySelector(
///   value: 2,
///   min: 0,
///   max: 10,
///   variant: TmQuantitySelectorVariant.pill,
///   onChanged: (value) {},
/// )
/// ```
class TmQuantitySelector extends StatelessWidget {
  /// Crea el [TmQuantitySelector].
  const TmQuantitySelector({
    super.key,
    required this.value,
    this.min = 0,
    this.max = 100,
    this.step = 1,
    this.onChanged,
    this.enabled = true,
    this.variant = TmQuantitySelectorVariant.outlined,
    this.color,
    this.onColor,
  }) : assert(min >= 0, 'min debe ser >= 0'),
       assert(max >= min, 'max debe ser >= min'),
       assert(step > 0, 'step debe ser > 0');

  /// Valor actual.
  final num value;

  /// Valor mínimo.
  final num min;

  /// Valor máximo.
  final num max;

  /// Incremento por paso.
  final num step;

  /// Callback al cambiar. Si es null, el selector está deshabilitado.
  final ValueChanged<num>? onChanged;

  /// Si el control está habilitado.
  final bool enabled;

  /// Variante visual.
  final TmQuantitySelectorVariant variant;

  /// Fondo de la cápsula ([TmQuantitySelectorVariant.pill]).
  /// Por defecto `colors.primary`.
  final Color? color;

  /// Color del contenido de la cápsula ([TmQuantitySelectorVariant.pill]):
  /// botones y contador. Por defecto `colors.onPrimary`.
  final Color? onColor;

  bool get _interactive => onChanged != null && enabled;

  bool get _canDecrement => _interactive && value > min;

  bool get _canIncrement => _interactive && value < max;

  void _decrement() => onChanged?.call((value - step).clamp(min, max));

  void _increment() => onChanged?.call((value + step).clamp(min, max));

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    if (variant == TmQuantitySelectorVariant.pill) {
      return _buildPill(tm);
    }

    final isSolid = variant == TmQuantitySelectorVariant.solid;

    final controls = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button(icon: Icons.remove, onPressed: _canDecrement ? _decrement : null, solid: isSolid),
        SizedBox(
          width: isSolid ? 28 : 56,
          child: Text(_format(value), textAlign: TextAlign.center, style: _numberStyle(tm, isSolid)),
        ),
        _button(icon: Icons.add, onPressed: _canIncrement ? _increment : null, solid: isSolid),
      ],
    );

    if (isSolid) {
      return controls;
    }

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: colors.border, width: 1.5),
        borderRadius: BorderRadius.circular(TmRadius.sm),
      ),
      child: controls,
    );
  }

  Widget _buildPill(TmThemeData tm) {
    final background = color ?? tm.colors.primary;
    final foreground = onColor ?? tm.colors.onPrimary;

    return Container(
      height: TmSizes.controlSm,
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.xxs),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(TmRadius.full)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _PillButton(
            icon: Icons.remove,
            background: foreground,
            foreground: background,
            onPressed: _canDecrement ? _decrement : null,
          ),
          SizedBox(
            width: 32,
            child: Text(
              _format(value),
              textAlign: TextAlign.center,
              style: tm.textTheme.bodySMMedium.copyWith(color: foreground),
            ),
          ),
          _PillButton(
            icon: Icons.add,
            background: foreground,
            foreground: background,
            onPressed: _canIncrement ? _increment : null,
          ),
        ],
      ),
    );
  }

  Widget _button({required IconData icon, required VoidCallback? onPressed, required bool solid}) {
    return TmIconButton(
      icon: icon,
      variant: solid ? TmButtonVariant.primary : TmButtonVariant.ghost,
      size: TmButtonSize.small,
      shape: solid ? TmIconButtonShape.square : TmIconButtonShape.circle,
      onPressed: onPressed,
    );
  }

  TextStyle _numberStyle(TmThemeData tm, bool solid) {
    final base = solid ? tm.textTheme.bodySemiBold : tm.textTheme.bodyMedium;
    return base.copyWith(color: enabled ? tm.colors.textPrimary : tm.colors.textDisabled);
  }

  String _format(num current) => current % 1 == 0 ? current.toInt().toString() : current.toString();
}

class _PillButton extends StatelessWidget {
  const _PillButton({required this.icon, required this.background, required this.foreground, this.onPressed});

  final IconData icon;
  final Color background;
  final Color foreground;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;

    return Material(
      color: enabled ? background : background.withValues(alpha: 0.4),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onPressed,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 28,
          height: 28,
          child: Center(
            child: Icon(
              icon,
              size: TmSizes.iconSm,
              color: foreground.withValues(alpha: enabled ? 1 : 0.4),
            ),
          ),
        ),
      ),
    );
  }
}

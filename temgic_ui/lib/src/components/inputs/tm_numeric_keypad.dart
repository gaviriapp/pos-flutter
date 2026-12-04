import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';

/// Teclado numérico visual de TEMGIC UI.
///
/// Emite caracteres por [onKey] (`'0'..'9'` y `'.'` cuando [decimal]) y
/// notifica [onBackspace] / [onClear]. No maneja el valor: el consumidor
/// actualiza su input. Útil para POS y dispositivos táctiles.
///
/// ## Ejemplo:
/// ```dart
/// TmNumericKeypad(
///   decimal: false,
///   onKey: (key) => _controller.text += key,
///   onBackspace: () => _controller.text = _controller.text.substring(0, _controller.text.length - 1),
///   onClear: () => _controller.clear(),
/// )
/// ```
class TmNumericKeypad extends StatelessWidget {
  /// Callback al presionar una tecla numérica (o el punto decimal)
  final ValueChanged<String>? onKey;

  /// Callback del botón borrar (⌫)
  final VoidCallback? onBackspace;

  /// Callback del botón limpiar (`C`, solo cuando [decimal] es false)
  final VoidCallback? onClear;

  /// Si muestra el punto decimal
  final bool decimal;

  /// Si el teclado está habilitado
  final bool enabled;

  /// Alto de cada tecla
  final double keyHeight;

  /// Separación entre teclas
  final double spacing;

  const TmNumericKeypad({
    super.key,
    this.onKey,
    this.onBackspace,
    this.onClear,
    this.decimal = false,
    this.enabled = true,
    this.keyHeight = TmSizes.controlLg,
    this.spacing = TmSpacing.xs,
  });

  @override
  Widget build(BuildContext context) {
    final bottomLeft = decimal
        ? _buildKey(context, label: '.', onTap: onKey == null ? null : () => onKey!('.'))
        : _buildKey(context, label: 'C', onTap: onClear);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _row(context, ['1', '2', '3']),
        SizedBox(height: spacing),
        _row(context, ['4', '5', '6']),
        SizedBox(height: spacing),
        _row(context, ['7', '8', '9']),
        SizedBox(height: spacing),
        Row(
          children: [
            Expanded(child: bottomLeft),
            SizedBox(width: spacing),
            Expanded(
              child: _buildKey(context, label: '0', onTap: onKey == null ? null : () => onKey!('0')),
            ),
            SizedBox(width: spacing),
            Expanded(
              child: _buildKey(context, icon: Icons.backspace_outlined, onTap: onBackspace),
            ),
          ],
        ),
      ],
    );
  }

  Widget _row(BuildContext context, List<String> labels) {
    final children = <Widget>[];
    for (var i = 0; i < labels.length; i++) {
      if (i > 0) {
        children.add(SizedBox(width: spacing));
      }
      final label = labels[i];
      children.add(
        Expanded(
          child: _buildKey(context, label: label, onTap: onKey == null ? null : () => onKey!(label)),
        ),
      );
    }
    return Row(children: children);
  }

  Widget _buildKey(BuildContext context, {String? label, IconData? icon, VoidCallback? onTap}) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final isEnabled = enabled && onTap != null;

    return Material(
      color: colors.surfaceVariant,
      borderRadius: BorderRadius.circular(TmRadius.md),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: isEnabled ? onTap : null,
        child: SizedBox(
          height: keyHeight,
          child: Center(
            child: icon != null
                ? Icon(icon, size: TmSizes.iconMd, color: isEnabled ? colors.iconPrimary : colors.iconDisabled)
                : Text(
                    label ?? '',
                    style: tm.textTheme.subheadingSM.copyWith(
                      color: isEnabled ? colors.textPrimary : colors.textDisabled,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

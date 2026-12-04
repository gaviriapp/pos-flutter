import 'package:flutter/material.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_sizes.dart';
import '../../foundations/tm_spacing.dart';
import '../inputs/tm_input_decoration.dart';

/// Shell interno de campos picker.
///
/// Renderiza el mismo look que `TmInput` (via `TmInputDecoration`) pero sin
/// `TextField`: muestra un texto, un ícono y soporta tap + limpiar.
class TmPickerShell extends StatelessWidget {
  const TmPickerShell({
    super.key,
    this.text,
    this.hint,
    required this.icon,
    this.onTap,
    this.onClear,
    this.enabled = true,
  });

  /// Texto del valor seleccionado (null o vacío muestra el hint)
  final String? text;

  /// Texto del placeholder
  final String? hint;

  /// Ícono del picker (calendario, reloj, etc.)
  final IconData icon;

  /// Callback al tocar el campo
  final VoidCallback? onTap;

  /// Callback para limpiar el valor (si es null no se muestra el botón)
  final VoidCallback? onClear;

  /// Si el campo está habilitado
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final hasValue = text != null && text!.isNotEmpty;
    final iconColor = enabled ? colors.iconSecondary : colors.textDisabled;

    return GestureDetector(
      onTap: enabled ? onTap : null,
      behavior: HitTestBehavior.opaque,
      child: InputDecorator(
        decoration: TmInputDecoration.build(
          context,
          enabled: enabled,
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasValue && onClear != null)
                IconButton(
                  onPressed: enabled ? onClear : null,
                  icon: Icon(Icons.close, size: TmSizes.iconMd),
                  color: iconColor,
                  tooltip: 'Limpiar',
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                ),
              Padding(
                padding: const EdgeInsets.only(right: TmSpacing.sm),
                child: Icon(icon, size: TmSizes.iconMd, color: iconColor),
              ),
            ],
          ),
        ),
        child: Text(
          hasValue ? text! : (hint ?? ''),
          style: hasValue
              ? tm.textTheme.bodyRegular.copyWith(color: enabled ? colors.textPrimary : colors.textDisabled)
              : TmInputDecoration.hintStyle(context),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

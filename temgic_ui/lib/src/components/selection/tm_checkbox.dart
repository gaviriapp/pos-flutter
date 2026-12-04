import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/tm_radius.dart';
import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';

/// Checkbox de TEMGIC UI con label opcional.
///
/// Soporta modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName]), igual que los inputs.
///
/// ## Ejemplos:
/// ```dart
/// TmCheckbox(
///   label: 'Acepto los términos',
///   value: false,
///   onChanged: (value) {},
/// )
///
/// TmCheckbox(
///   label: 'Acepto los términos',
///   formControlName: 'terms',
/// )
/// ```
class TmCheckbox extends StatelessWidget {
  /// Valor actual (modo plano)
  final bool value;

  /// Callback de cambio (modo plano)
  final ValueChanged<bool?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<bool>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Texto junto al checkbox
  final String? label;

  /// Si el campo está habilitado (modo plano)
  final bool enabled;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmCheckbox({
    super.key,
    this.value = false,
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.label,
    this.enabled = true,
    this.helperText,
    this.errorText,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<bool>(
      value: value,
      onChanged: onChanged,
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        return TmFieldLayout(
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: _buildRow(context, state),
        );
      },
    );
  }

  Widget _buildRow(BuildContext context, TmFieldState<bool> state) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final checked = state.value ?? false;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: checked,
          onChanged: state.onChanged,
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return colors.surfaceDisabled;
            }
            if (states.contains(WidgetState.selected)) {
              return colors.primary;
            }
            return Colors.transparent;
          }),
          checkColor: colors.onPrimary,
          side: BorderSide(color: state.enabled ? colors.border : colors.textDisabled, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TmRadius.xs)),
        ),
        if (label != null) ...[
          const SizedBox(width: TmSpacing.xs),
          Flexible(
            child: GestureDetector(
              onTap: state.onChanged == null ? null : () => state.onChanged!(!checked),
              child: Text(
                label!,
                style: tm.textTheme.bodyRegular.copyWith(
                  color: state.enabled ? colors.textPrimary : colors.textDisabled,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

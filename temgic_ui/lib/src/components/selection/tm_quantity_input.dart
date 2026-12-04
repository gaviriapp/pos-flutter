import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import 'tm_quantity_selector.dart';

/// Control de cantidad de TEMGIC UI (botones – / +).
///
/// Soporta modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName] con `FormControl<num>`), igual que los inputs.
/// Internamente reutiliza [TmQuantitySelector].
///
/// ## Ejemplo:
/// ```dart
/// TmQuantityInput(
///   labelText: 'Cantidad',
///   value: 1,
///   min: 0,
///   max: 10,
///   onChanged: (value) {},
/// )
/// ```
class TmQuantityInput extends StatelessWidget {
  /// Label que aparece arriba
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Si el control está habilitado (modo plano)
  final bool enabled;

  /// Valor actual (modo plano)
  final num value;

  /// Valor mínimo
  final num min;

  /// Valor máximo
  final num max;

  /// Incremento por paso
  final num step;

  /// Callback de cambio (modo plano)
  final ValueChanged<num>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<num>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmQuantityInput({
    super.key,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.value = 0,
    this.min = 0,
    this.max = 100,
    this.step = 1,
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<num>(
      value: value,
      onChanged: onChanged == null
          ? null
          : (newValue) {
              if (newValue != null) {
                onChanged!(newValue);
              }
            },
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        final current = state.value ?? value;

        return TmFieldLayout(
          labelText: labelText,
          labelStyle: labelStyle,
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: Align(
            alignment: Alignment.centerLeft,
            child: TmQuantitySelector(
              value: current,
              min: min,
              max: max,
              step: step,
              enabled: state.enabled,
              onChanged: state.onChanged,
              variant: TmQuantitySelectorVariant.outlined,
            ),
          ),
        );
      },
    );
  }
}

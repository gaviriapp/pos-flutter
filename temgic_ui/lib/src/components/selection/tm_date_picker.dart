import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import 'tm_picker_format.dart';
import 'tm_picker_shell.dart';

/// Selector de fecha de TEMGIC UI (formato `dd/MM/yyyy`).
///
/// Abre el date picker de Material con el look de `TmInput`. Soporta modo
/// plano ([value]/[onChanged]) y reactive ([formControl] o [formControlName]
/// con `FormControl<DateTime>`).
///
/// ## Ejemplo:
/// ```dart
/// TmDatePicker(
///   labelText: 'Fecha de nacimiento',
///   value: DateTime(1995, 5, 20),
///   onChanged: (date) {},
/// )
/// ```
class TmDatePicker extends StatelessWidget {
  /// Valor seleccionado (modo plano)
  final DateTime? value;

  /// Callback de cambio (modo plano)
  final ValueChanged<DateTime?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<DateTime>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Label que aparece arriba del campo
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto del placeholder
  final String? hint;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Si el campo está habilitado (modo plano)
  final bool enabled;

  /// Si muestra la acción para limpiar el valor
  final bool clearable;

  /// Fecha mínima seleccionable
  final DateTime? firstDate;

  /// Fecha máxima seleccionable
  final DateTime? lastDate;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmDatePicker({
    super.key,
    this.value,
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.labelText,
    this.labelStyle,
    this.hint,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.clearable = false,
    this.firstDate,
    this.lastDate,
    this.validationMessages,
    this.showErrors = true,
  });

  Future<void> _openPicker(BuildContext context, TmFieldState<DateTime> state) async {
    final now = DateTime.now();
    final first = firstDate ?? DateTime(1900);
    final last = lastDate ?? DateTime(now.year + 10, 12, 31);

    var initial = state.value ?? now;
    if (initial.isBefore(first)) {
      initial = first;
    }
    if (initial.isAfter(last)) {
      initial = last;
    }

    final result = await showDatePicker(context: context, initialDate: initial, firstDate: first, lastDate: last);

    if (result != null) {
      state.onChanged?.call(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<DateTime>(
      value: value,
      onChanged: onChanged,
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        final date = state.value;

        return TmFieldLayout(
          labelText: labelText,
          labelStyle: labelStyle,
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: TmPickerShell(
            text: date == null ? null : formatTmDate(date),
            hint: hint ?? labelText,
            icon: Icons.calendar_today_outlined,
            enabled: state.enabled,
            onTap: () => _openPicker(context, state),
            onClear: clearable ? () => state.onChanged?.call(null) : null,
          ),
        );
      },
    );
  }
}

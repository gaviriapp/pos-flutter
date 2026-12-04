import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import 'tm_picker_format.dart';
import 'tm_picker_shell.dart';

/// Selector de hora de TEMGIC UI (formato 12h con AM/PM).
///
/// Abre el time picker de Material con el look de `TmInput`. Soporta modo
/// plano ([value]/[onChanged]) y reactive ([formControl] o [formControlName]
/// con `FormControl<TimeOfDay>`).
///
/// ## Ejemplo:
/// ```dart
/// TmTimePicker(
///   labelText: 'Hora de entrega',
///   value: const TimeOfDay(hour: 15, minute: 30),
///   onChanged: (time) {},
/// )
/// ```
class TmTimePicker extends StatelessWidget {
  /// Valor seleccionado (modo plano)
  final TimeOfDay? value;

  /// Callback de cambio (modo plano)
  final ValueChanged<TimeOfDay?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<TimeOfDay>? formControl;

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

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmTimePicker({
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
    this.validationMessages,
    this.showErrors = true,
  });

  Future<void> _openPicker(BuildContext context, TmFieldState<TimeOfDay> state) async {
    final result = await showTimePicker(
      context: context,
      initialTime: state.value ?? TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false), child: child!);
      },
    );

    if (result != null) {
      state.onChanged?.call(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<TimeOfDay>(
      value: value,
      onChanged: onChanged,
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        final time = state.value;

        return TmFieldLayout(
          labelText: labelText,
          labelStyle: labelStyle,
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: TmPickerShell(
            text: time == null ? null : formatTmTime(time),
            hint: hint ?? labelText,
            icon: Icons.schedule_outlined,
            enabled: state.enabled,
            onTap: () => _openPicker(context, state),
            onClear: clearable ? () => state.onChanged?.call(null) : null,
          ),
        );
      },
    );
  }
}

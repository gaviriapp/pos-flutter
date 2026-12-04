import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import 'tm_picker_format.dart';
import 'tm_picker_shell.dart';

/// Selector de rango de fechas de TEMGIC UI
/// (formato `dd/MM/yyyy - dd/MM/yyyy`).
///
/// Abre el date range picker de Material con el look de `TmInput`. Soporta
/// modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName] con `FormControl<DateTimeRange>`).
///
/// ## Ejemplo:
/// ```dart
/// TmDateRangePicker(
///   labelText: 'Periodo',
///   value: DateTimeRange(
///     start: DateTime(2024, 1, 1),
///     end: DateTime(2024, 1, 31),
///   ),
///   onChanged: (range) {},
/// )
/// ```
class TmDateRangePicker extends StatelessWidget {
  /// Valor seleccionado (modo plano)
  final DateTimeRange? value;

  /// Callback de cambio (modo plano)
  final ValueChanged<DateTimeRange?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<DateTimeRange>? formControl;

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

  const TmDateRangePicker({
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

  Future<void> _openPicker(BuildContext context, TmFieldState<DateTimeRange> state) async {
    final now = DateTime.now();
    final first = firstDate ?? DateTime(1900);
    final last = lastDate ?? DateTime(now.year + 10, 12, 31);

    var initial = state.value;
    if (initial != null) {
      var start = initial.start;
      var end = initial.end;
      if (start.isBefore(first)) {
        start = first;
      }
      if (end.isAfter(last)) {
        end = last;
      }
      initial = start.isAfter(end) ? null : DateTimeRange(start: start, end: end);
    }

    final result = await showDateRangePicker(
      context: context,
      initialDateRange: initial,
      firstDate: first,
      lastDate: last,
    );

    if (result != null) {
      state.onChanged?.call(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<DateTimeRange>(
      value: value,
      onChanged: onChanged,
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        final range = state.value;

        return TmFieldLayout(
          labelText: labelText,
          labelStyle: labelStyle,
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: TmPickerShell(
            text: range == null ? null : formatTmDateRange(range),
            hint: hint ?? labelText,
            icon: Icons.date_range_outlined,
            enabled: state.enabled,
            onTap: () => _openPicker(context, state),
            onClear: clearable ? () => state.onChanged?.call(null) : null,
          ),
        );
      },
    );
  }
}

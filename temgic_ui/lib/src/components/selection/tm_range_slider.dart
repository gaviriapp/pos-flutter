import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import '../inputs/tm_input_decoration.dart';

/// Slider de rango de TEMGIC UI (barra con dos thumbs).
///
/// Soporta modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName] con `FormControl<RangeValues>`).
///
/// ## Ejemplo:
/// ```dart
/// TmRangeSlider(
///   labelText: 'Precio',
///   value: const RangeValues(10, 50),
///   min: 0,
///   max: 100,
///   showValue: true,
///   onChanged: (values) {},
/// )
/// ```
class TmRangeSlider extends StatelessWidget {
  /// Label que aparece arriba
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto de ayuda
  final String? helperText;

  /// Texto de error (modo plano)
  final String? errorText;

  /// Si el slider está habilitado (modo plano)
  final bool enabled;

  /// Valores (modo plano)
  final RangeValues value;

  /// Valor mínimo
  final double min;

  /// Valor máximo
  final double max;

  /// Divisiones (null = continuo)
  final int? divisions;

  /// Si muestra el rango actual
  final bool showValue;

  /// Callback de cambio (modo plano)
  final ValueChanged<RangeValues>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<RangeValues>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmRangeSlider({
    super.key,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.value = const RangeValues(0, 1),
    this.min = 0,
    this.max = 1,
    this.divisions,
    this.showValue = false,
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  Widget build(BuildContext context) {
    return TmFieldBinding<RangeValues>(
      value: value,
      onChanged: onChanged == null
          ? null
          : (values) {
              if (values != null) {
                onChanged!(values);
              }
            },
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      enabled: enabled,
      builder: (context, state) {
        final tm = TmTheme.of(context);
        final colors = tm.colors;
        final current = state.value ?? value;
        final start = current.start.clamp(min, max).toDouble();
        final end = current.end.clamp(min, max).toDouble();
        final values = RangeValues(start, end);

        final header = _buildHeader(context, tm, values);

        return TmFieldLayout(
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ?header,
              RangeSlider(
                values: values,
                min: min,
                max: max,
                divisions: divisions,
                onChanged: state.onChanged == null ? null : (newValues) => state.onChanged!(newValues),
                activeColor: colors.primary,
                inactiveColor: colors.surfaceVariant,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget? _buildHeader(BuildContext context, TmThemeData tm, RangeValues current) {
    if (labelText == null && !showValue) {
      return null;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: TmSpacing.xxs),
      child: Row(
        children: [
          if (labelText != null)
            Expanded(child: Text(labelText!, style: labelStyle ?? TmInputDecoration.labelStyle(context))),
          if (showValue)
            Text(
              '${_formatValue(current.start)} – ${_formatValue(current.end)}',
              style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.primary),
            ),
        ],
      ),
    );
  }

  String _formatValue(double current) {
    return current % 1 == 0 ? current.toInt().toString() : current.toStringAsFixed(1);
  }
}

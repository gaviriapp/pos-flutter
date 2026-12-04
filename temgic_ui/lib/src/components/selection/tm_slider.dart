import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import '../../foundations/theme/tm_theme_data.dart';
import '../../foundations/tm_spacing.dart';
import '../common/tm_field_binding.dart';
import '../common/tm_field_layout.dart';
import '../inputs/tm_input_decoration.dart';

/// Slider de un valor de TEMGIC UI (barra con un thumb).
///
/// Soporta modo plano ([value]/[onChanged]) y reactive ([formControl] o
/// [formControlName] con `FormControl<double>`), igual que los inputs.
///
/// ## Ejemplo:
/// ```dart
/// TmSlider(
///   labelText: 'Descuento (%)',
///   value: 15,
///   min: 0,
///   max: 100,
///   divisions: 20,
///   showValue: true,
///   onChanged: (value) {},
/// )
/// ```
class TmSlider extends StatelessWidget {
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

  /// Valor (modo plano)
  final double value;

  /// Valor mínimo
  final double min;

  /// Valor máximo
  final double max;

  /// Divisiones (null = continuo)
  final int? divisions;

  /// Si muestra el valor actual
  final bool showValue;

  /// Callback de cambio (modo plano)
  final ValueChanged<double>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<double>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  const TmSlider({
    super.key,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.value = 0,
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
    return TmFieldBinding<double>(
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
        final tm = TmTheme.of(context);
        final colors = tm.colors;
        final current = (state.value ?? min).clamp(min, max).toDouble();

        final header = _buildHeader(context, tm, current);

        return TmFieldLayout(
          helperText: helperText,
          errorText: state.errorText ?? errorText,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ?header,
              Slider(
                value: current,
                min: min,
                max: max,
                divisions: divisions,
                onChanged: state.onChanged,
                activeColor: colors.primary,
                inactiveColor: colors.surfaceVariant,
                thumbColor: colors.primary,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget? _buildHeader(BuildContext context, TmThemeData tm, double current) {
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
            Text(_formatValue(current), style: tm.textTheme.bodySMMedium.copyWith(color: tm.colors.primary)),
        ],
      ),
    );
  }

  String _formatValue(double current) {
    return current % 1 == 0 ? current.toInt().toString() : current.toStringAsFixed(1);
  }
}

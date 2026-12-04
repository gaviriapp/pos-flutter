import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'tm_input.dart';

/// Input numérico de TEMGIC UI.
///
/// Es un wrapper sobre [TmInput] que configura teclado numérico y filtra la
/// entrada según [allowDecimals] y [allowNegative]. La validación de rangos
/// (min/max) es responsabilidad de los validadores de reactive_forms.
///
/// Soporta modo plano, [formControlName] (dentro de un `ReactiveForm`) y
/// [formControl] (reactive suelto, admite `FormControl<int>` o
/// `FormControl<double>`).
///
/// ## Ejemplo:
/// ```dart
/// TmNumberInput(
///   labelText: 'Cantidad',
///   hintText: '0',
///   allowDecimals: false,
///   controller: _quantityController,
/// )
/// ```
class TmNumberInput extends StatelessWidget {
  /// Permite decimales (separador `.`)
  final bool allowDecimals;

  /// Permite valores negativos
  final bool allowNegative;

  /// Controlador del texto (modo plano).
  final TextEditingController? controller;

  /// Control de reactive_forms para uso suelto, sin `ReactiveForm`.
  final FormControl<num>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro.
  final String? formControlName;

  /// Callback cuando el valor cambia. Recibe el valor como [String].
  final ValueChanged<String>? onChanged;

  /// Callback cuando se completa la edición. Recibe el valor como [String].
  final ValueChanged<String>? onSubmitted;

  /// Texto del placeholder
  final String? hintText;

  /// Texto del label que aparece arriba del input
  final String? labelText;

  /// Estilo personalizado del label
  final TextStyle? labelStyle;

  /// Texto de ayuda que aparece debajo del input
  final String? helperText;

  /// Texto de error que aparece debajo del input (solo modo plano)
  final String? errorText;

  /// Ícono que aparece al inicio del input
  final Widget? prefixIcon;

  /// Ícono que aparece al final del input
  final Widget? suffixIcon;

  /// Si el input está habilitado (solo modo plano)
  final bool enabled;

  /// Si es de solo lectura
  final bool readOnly;

  /// Si se debe seleccionar todo el texto al obtener foco
  final bool autofocus;

  /// Si se debe mostrar el contador de caracteres
  final bool showCounter;

  /// Longitud máxima del texto
  final int? maxLength;

  /// Validadores de formato de entrada adicionales
  final List<TextInputFormatter>? inputFormatters;

  /// Acción del teclado
  final TextInputAction? textInputAction;

  /// Nodo de foco del input
  final FocusNode? focusNode;

  /// Mensajes de validación personalizados (solo modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el campo es inválido y tocado
  /// (solo modo reactive)
  final bool showErrors;

  const TmNumberInput({
    super.key,
    this.allowDecimals = false,
    this.allowNegative = false,
    this.controller,
    this.formControl,
    this.formControlName,
    this.onChanged,
    this.onSubmitted,
    this.hintText,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.showCounter = false,
    this.maxLength,
    this.inputFormatters,
    this.textInputAction,
    this.focusNode,
    this.validationMessages,
    this.showErrors = true,
  });

  static final RegExp _unsignedInteger = RegExp(r'^\d*$');
  static final RegExp _signedInteger = RegExp(r'^-?\d*$');
  static final RegExp _unsignedDecimal = RegExp(r'^\d*\.?\d*$');
  static final RegExp _signedDecimal = RegExp(r'^-?\d*\.?\d*$');

  RegExp get _pattern {
    if (allowDecimals) {
      return allowNegative ? _signedDecimal : _unsignedDecimal;
    }
    return allowNegative ? _signedInteger : _unsignedInteger;
  }

  List<TextInputFormatter> get _formatters {
    return [
      TextInputFormatter.withFunction((oldValue, newValue) {
        if (newValue.text.isEmpty || _pattern.hasMatch(newValue.text)) {
          return newValue;
        }
        return oldValue;
      }),
      ...?inputFormatters,
    ];
  }

  @override
  Widget build(BuildContext context) {
    return TmInput<num>(
      controller: controller,
      formControl: formControl,
      formControlName: formControlName,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      hintText: hintText,
      labelText: labelText,
      labelStyle: labelStyle,
      helperText: helperText,
      errorText: errorText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      enabled: enabled,
      readOnly: readOnly,
      autofocus: autofocus,
      showCounter: showCounter,
      keyboardType: TextInputType.numberWithOptions(decimal: allowDecimals, signed: allowNegative),
      textInputAction: textInputAction,
      inputFormatters: _formatters,
      maxLength: maxLength,
      focusNode: focusNode,
      validationMessages: validationMessages,
      showErrors: showErrors,
    );
  }
}

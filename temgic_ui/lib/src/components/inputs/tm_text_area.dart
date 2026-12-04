import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'tm_input.dart';

/// Área de texto multilínea de TEMGIC UI.
///
/// Es un wrapper sobre [TmInput] con valores por defecto para textos largos:
/// [minLines] 3, [maxLines] 6, teclado multilínea y acción de nueva línea.
///
/// Soporta modo plano, [formControlName] (dentro de un `ReactiveForm`) y
/// [formControl] (reactive suelto).
///
/// ## Ejemplo:
/// ```dart
/// TmTextArea(
///   labelText: 'Notas',
///   hintText: 'Escribe tus notas',
///   maxLength: 200,
///   showCounter: true,
///   controller: _notesController,
/// )
/// ```
class TmTextArea extends StatelessWidget {
  /// Controlador del texto (modo plano).
  final TextEditingController? controller;

  /// Control de reactive_forms para uso suelto, sin `ReactiveForm`.
  final FormControl<String>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro.
  final String? formControlName;

  /// Callback cuando el texto cambia. Recibe el valor como [String].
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

  /// Si el input está habilitado (solo modo plano)
  final bool enabled;

  /// Si es de solo lectura
  final bool readOnly;

  /// Si se debe seleccionar todo el texto al obtener foco
  final bool autofocus;

  /// Si se debe mostrar el contador de caracteres
  final bool showCounter;

  /// Número mínimo de líneas visibles
  final int minLines;

  /// Número máximo de líneas visibles
  final int maxLines;

  /// Longitud máxima del texto
  final int? maxLength;

  /// Validadores de formato de entrada
  final List<TextInputFormatter>? inputFormatters;

  /// Nodo de foco del input
  final FocusNode? focusNode;

  /// Mensajes de validación personalizados (solo modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el campo es inválido y tocado
  /// (solo modo reactive)
  final bool showErrors;

  const TmTextArea({
    super.key,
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
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.showCounter = false,
    this.minLines = 3,
    this.maxLines = 6,
    this.maxLength,
    this.inputFormatters,
    this.focusNode,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  Widget build(BuildContext context) {
    return TmInput<String>(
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
      enabled: enabled,
      readOnly: readOnly,
      autofocus: autofocus,
      showCounter: showCounter,
      keyboardType: TextInputType.multiline,
      textInputAction: TextInputAction.newline,
      inputFormatters: inputFormatters,
      minLines: minLines,
      maxLines: maxLines,
      maxLength: maxLength,
      focusNode: focusNode,
      validationMessages: validationMessages,
      showErrors: showErrors,
    );
  }
}

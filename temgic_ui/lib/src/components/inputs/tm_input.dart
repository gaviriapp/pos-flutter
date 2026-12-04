import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'tm_input_decoration.dart';

/// Input base de TEMGIC UI.
///
/// Es el punto de partida de todos los campos de texto del design system y
/// centraliza el estilo a través de [TmInputDecoration].
///
/// Soporta tres modos de uso:
///
/// - **Plano** (Flutter puro): pasa [controller] y [onChanged].
/// - **Reactive dentro de un form**: pasa [formControlName] y el control se
///   resuelve desde el [ReactiveForm] ancestro.
/// - **Reactive suelto**: pasa [formControl] directamente, sin necesidad de
///   un [ReactiveForm] (ideal para un solo input).
///
/// En modo reactive, el estado enabled/disabled y los errores los controla el
/// [FormControl]; [enabled] y [errorText] solo aplican en modo plano.
///
/// ## Ejemplos:
/// ```dart
/// // Plano
/// TmInput(
///   labelText: 'Email',
///   controller: _emailController,
///   onChanged: (value) => print(value),
/// )
///
/// // Reactive dentro de un ReactiveForm
/// TmInput(formControlName: 'email')
///
/// // Reactive suelto
/// TmInput(formControl: FormControl<String>(value: ''))
/// ```
class TmInput<T> extends StatelessWidget {
  /// Controlador del texto (modo plano).
  final TextEditingController? controller;

  /// Control de reactive_forms para uso suelto, sin [ReactiveForm].
  final FormControl<T>? formControl;

  /// Nombre del control dentro del [ReactiveForm] ancestro.
  final String? formControlName;

  /// Callback cuando el texto cambia. Recibe el valor como [String].
  final ValueChanged<String>? onChanged;

  /// Callback cuando se completa la edición. Recibe el valor como [String].
  final ValueChanged<String>? onSubmitted;

  /// Callback cuando se toca el input.
  final VoidCallback? onTap;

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

  /// Si el texto es obscurecido (password)
  final bool obscureText;

  /// Si se debe seleccionar todo el texto al obtener foco
  final bool autofocus;

  /// Si se debe mostrar el contador de caracteres
  final bool showCounter;

  /// Tipo de teclado
  final TextInputType? keyboardType;

  /// Acción del teclado
  final TextInputAction? textInputAction;

  /// Validadores de formato de entrada
  final List<TextInputFormatter>? inputFormatters;

  /// Número máximo de líneas (1 para single line)
  final int? maxLines;

  /// Número mínimo de líneas
  final int? minLines;

  /// Longitud máxima del texto
  final int? maxLength;

  /// Nodo de foco del input
  final FocusNode? focusNode;

  /// Mensajes de validación personalizados (solo modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el campo es inválido y tocado
  /// (solo modo reactive)
  final bool showErrors;

  const TmInput({
    super.key,
    this.controller,
    this.formControl,
    this.formControlName,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.hintText,
    this.labelText,
    this.labelStyle,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled = true,
    this.readOnly = false,
    this.obscureText = false,
    this.autofocus = false,
    this.showCounter = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.focusNode,
    this.validationMessages,
    this.showErrors = true,
  }) : assert(formControl == null || formControlName == null, 'Usa formControl o formControlName, no ambos a la vez.'),
       assert(
         (formControl == null && formControlName == null) || enabled,
         'En modo reactive el estado enabled/disabled lo controla el FormControl '
         '(por ejemplo con markAsDisabled()).',
       ),
       assert(
         (formControl == null && formControlName == null) || errorText == null,
         'En modo reactive el error lo proveen los validadores del FormControl.',
       );

  bool get _isReactive => formControl != null || formControlName != null;

  @override
  Widget build(BuildContext context) {
    final field = _isReactive ? _buildReactive(context) : _buildPlain(context);

    if (labelText == null) {
      return field;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(labelText!, style: labelStyle ?? TmInputDecoration.labelStyle(context)),
        const SizedBox(height: TmInputDecoration.labelGap),
        field,
      ],
    );
  }

  Widget _buildPlain(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTap: onTap,
      enabled: enabled,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      minLines: minLines,
      maxLength: showCounter ? maxLength : null,
      autofocus: autofocus,
      readOnly: readOnly,
      focusNode: focusNode,
      style: enabled ? TmInputDecoration.textStyle(context) : TmInputDecoration.disabledTextStyle(context),
      decoration: TmInputDecoration.build(
        context,
        hintText: hintText,
        helperText: helperText,
        errorText: errorText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        enabled: enabled,
      ),
    );
  }

  Widget _buildReactive(BuildContext context) {
    return ReactiveStatusListenableBuilder(
      formControl: formControl,
      formControlName: formControlName,
      builder: (context, control, child) {
        final isEnabled = control.enabled;

        return ReactiveTextField<T>(
          formControl: formControl,
          formControlName: formControlName,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          inputFormatters: inputFormatters,
          maxLines: maxLines,
          minLines: minLines,
          maxLength: showCounter ? maxLength : null,
          autofocus: autofocus,
          readOnly: readOnly,
          focusNode: focusNode,
          validationMessages: validationMessages,
          showErrors: (c) => showErrors && c.invalid && c.touched,
          onChanged: onChanged == null ? null : (c) => onChanged!(c.value?.toString() ?? ''),
          onSubmitted: onSubmitted == null ? null : (c) => onSubmitted!(c.value?.toString() ?? ''),
          onTap: onTap == null ? null : (_) => onTap!(),
          style: isEnabled ? TmInputDecoration.textStyle(context) : TmInputDecoration.disabledTextStyle(context),
          decoration: TmInputDecoration.build(
            context,
            hintText: hintText,
            helperText: helperText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            enabled: isEnabled,
          ),
        );
      },
    );
  }
}

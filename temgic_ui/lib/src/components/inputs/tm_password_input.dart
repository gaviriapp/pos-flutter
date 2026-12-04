import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../foundations/theme/tm_theme.dart';
import 'tm_input.dart';

/// Input de contraseña de TEMGIC UI con toggle de visibilidad.
///
/// Es un wrapper sobre [TmInput] que añade un ícono al final para
/// mostrar/ocultar la contraseña. Inicia siempre oculto.
///
/// Soporta modo plano, [formControlName] (dentro de un `ReactiveForm`) y
/// [formControl] (reactive suelto).
///
/// ## Ejemplo:
/// ```dart
/// TmPasswordInput(
///   labelText: 'Contraseña',
///   hintText: 'Ingrese su contraseña',
///   controller: _passwordController,
/// )
/// ```
class TmPasswordInput extends StatefulWidget {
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

  /// Ícono que aparece al inicio del input
  final Widget? prefixIcon;

  /// Si el input está habilitado (solo modo plano)
  final bool enabled;

  /// Acción del teclado
  final TextInputAction? textInputAction;

  /// Validadores de formato de entrada
  final List<TextInputFormatter>? inputFormatters;

  /// Longitud máxima del texto
  final int? maxLength;

  /// Si se debe seleccionar todo el texto al obtener foco
  final bool autofocus;

  /// Si se debe mostrar el contador de caracteres
  final bool showCounter;

  /// Nodo de foco del input
  final FocusNode? focusNode;

  /// Mensajes de validación personalizados (solo modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el campo es inválido y tocado
  /// (solo modo reactive)
  final bool showErrors;

  const TmPasswordInput({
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
    this.prefixIcon,
    this.enabled = true,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.autofocus = false,
    this.showCounter = false,
    this.focusNode,
    this.validationMessages,
    this.showErrors = true,
  });

  @override
  State<TmPasswordInput> createState() => _TmPasswordInputState();
}

class _TmPasswordInputState extends State<TmPasswordInput> {
  bool _obscureText = true;

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return TmInput<String>(
      controller: widget.controller,
      formControl: widget.formControl,
      formControlName: widget.formControlName,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      hintText: widget.hintText,
      labelText: widget.labelText,
      labelStyle: widget.labelStyle,
      helperText: widget.helperText,
      errorText: widget.errorText,
      prefixIcon: widget.prefixIcon,
      suffixIcon: IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          color: tm.colors.iconSecondary,
        ),
        onPressed: widget.enabled ? _toggleVisibility : null,
      ),
      enabled: widget.enabled,
      obscureText: _obscureText,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.textInputAction,
      inputFormatters: widget.inputFormatters,
      maxLength: widget.maxLength,
      showCounter: widget.showCounter,
      autofocus: widget.autofocus,
      focusNode: widget.focusNode,
      validationMessages: widget.validationMessages,
      showErrors: widget.showErrors,
    );
  }
}

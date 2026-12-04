import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Campo de texto con label y asterisco opcional para el registro.
class RegistrationTextField extends StatelessWidget {
  /// Crea el campo.
  const new({
    required this.label,
    required this.formControlName,
    required this.hint,
    this.required = false,
    this.keyboardType,
    this.textInputAction,
    this.validationMessages,
    super.key,
  });

  /// Texto del label.
  final String label;

  /// Nombre del control dentro del formulario.
  final String formControlName;

  /// Texto del placeholder.
  final String hint;

  /// Si el campo es obligatorio.
  final bool required;

  /// Tipo de teclado.
  final TextInputType? keyboardType;

  /// Acción del teclado.
  final TextInputAction? textInputAction;

  /// Mensajes de validación.
  final Map<String, ValidationMessageFunction>? validationMessages;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final labelStyle = tm.textTheme.bodySMMedium.copyWith(color: colors.textPrimary);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: labelStyle),
            if (required) Text(' *', style: labelStyle.copyWith(color: colors.error)),
          ],
        ),
        const SizedBox(height: TmInputDecoration.labelGap),
        TmInput<String>(
          formControlName: formControlName,
          hintText: hint,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          validationMessages: validationMessages,
        ),
      ],
    );
  }
}

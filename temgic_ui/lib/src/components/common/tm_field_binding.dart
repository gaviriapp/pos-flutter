import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

/// Estado resuelto de un campo de selección (plano o reactive).
@immutable
class TmFieldState<T> {
  const TmFieldState({required this.value, required this.onChanged, required this.enabled, required this.errorText});

  /// Valor actual
  final T? value;

  /// Callback de cambio (null si el campo está deshabilitado)
  final ValueChanged<T?>? onChanged;

  /// Si el campo está habilitado
  final bool enabled;

  /// Error a mostrar (solo en modo reactive; en plano lo provee el widget)
  final String? errorText;
}

/// Adapta un campo de selección a modo plano o reactive.
///
/// - **Plano**: usa [value] y [onChanged].
/// - **Reactive**: usa [formControl] o [formControlName] a través de
///   [ReactiveFormField], que escucha cambios de valor, de status y de touched
///   (por eso los errores aparecen con `markAsTouched()` /
///   `markAllAsTouched()`), calcula el error con [validationMessages] y
///   [showErrors], y expone el estado enabled del control.
///
/// Es interno del paquete: lo comparten los componentes de selection.
class TmFieldBinding<T> extends StatelessWidget {
  const TmFieldBinding({
    super.key,
    required this.builder,
    this.value,
    this.onChanged,
    this.formControl,
    this.formControlName,
    this.validationMessages,
    this.showErrors = true,
    this.enabled = true,
  }) : assert(formControl == null || formControlName == null, 'Usa formControl o formControlName, no ambos a la vez.');

  /// Valor para modo plano
  final T? value;

  /// Callback para modo plano
  final ValueChanged<T?>? onChanged;

  /// Control de reactive_forms (modo reactive suelto)
  final FormControl<T>? formControl;

  /// Nombre del control dentro del `ReactiveForm` ancestro
  final String? formControlName;

  /// Mensajes de validación personalizados (modo reactive)
  final Map<String, ValidationMessageFunction>? validationMessages;

  /// Si se muestran los errores cuando el control está inválido y tocado
  final bool showErrors;

  /// Habilitado en modo plano
  final bool enabled;

  /// Construye el widget a partir del estado resuelto
  final Widget Function(BuildContext context, TmFieldState<T> state) builder;

  bool get _isReactive => formControl != null || formControlName != null;

  @override
  Widget build(BuildContext context) {
    if (!_isReactive) {
      return builder(
        context,
        TmFieldState<T>(value: value, onChanged: enabled ? onChanged : null, enabled: enabled, errorText: null),
      );
    }

    return ReactiveFormField<T, T>(
      formControl: formControl,
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: (control) => showErrors && control.invalid && control.touched,
      builder: (field) {
        return builder(
          context,
          TmFieldState<T>(
            value: field.value,
            onChanged: field.control.enabled
                ? (newValue) {
                    field.didChange(newValue);
                    field.control.markAsTouched();
                  }
                : null,
            enabled: field.control.enabled,
            errorText: field.errorText,
          ),
        );
      },
    );
  }
}

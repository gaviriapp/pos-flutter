import 'package:reactive_forms/reactive_forms.dart';

/// Valida que el texto no sea solo espacios.
Map<String, dynamic>? requiredTrimmedValidator(AbstractControl<dynamic> control) {
  final value = control.value;
  if (value is String && value.trim().isNotEmpty) {
    return null;
  }
  return {ValidationMessage.required: true};
}

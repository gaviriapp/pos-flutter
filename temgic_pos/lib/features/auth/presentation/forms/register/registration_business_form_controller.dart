import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_business_params.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario del paso 1 del registro.
abstract final class RegistrationBusinessFormController {
  /// Nombre del control del nombre comercial.
  static const commercialNameControl = 'commercialName';

  /// Nombre del control de la razón social.
  static const legalNameControl = 'legalName';

  /// Nombre del control del NIT.
  static const taxIdControl = 'taxId';

  /// Nombre del control del correo electrónico.
  static const emailControl = 'email';

  /// Construye el formulario del paso 1.
  static FormGroup build({RegistrationBusinessParams? initial}) {
    return FormGroup({
      commercialNameControl: FormControl<String>(
        value: initial?.commercialName ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      legalNameControl: FormControl<String>(value: initial?.legalName ?? ''),
      taxIdControl: FormControl<String>(value: initial?.taxId ?? ''),
      emailControl: FormControl<String>(
        value: initial?.email ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator), Validators.email],
      ),
    });
  }
}

import 'dart:typed_data';

import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_business_form_controller.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_business_params.dart';

/// Mapper del formulario del paso 1 del registro.
abstract final class RegistrationBusinessFormMapper {
  /// Construye los parámetros a partir del formulario.
  static RegistrationBusinessParams? fromForm(FormGroup form, {Uint8List? logo}) {
    final commercialName =
        (form.control(RegistrationBusinessFormController.commercialNameControl).value as String?)?.trim() ?? '';
    final legalName =
        (form.control(RegistrationBusinessFormController.legalNameControl).value as String?)?.trim() ?? '';
    final taxId = (form.control(RegistrationBusinessFormController.taxIdControl).value as String?)?.trim() ?? '';
    final email = (form.control(RegistrationBusinessFormController.emailControl).value as String?)?.trim() ?? '';

    if (commercialName.isEmpty || email.isEmpty) {
      return null;
    }

    return RegistrationBusinessParams(
      commercialName: commercialName,
      legalName: legalName,
      taxId: taxId,
      email: email,
      logo: logo,
    );
  }
}

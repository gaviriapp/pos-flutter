import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_establishment_form_controller.dart';
import 'package:temgic_pos/features/auth/presentation/forms/register/registration_establishment_params.dart';
import 'package:temgic_pos/features/auth/presentation/models/register/mock_registration_locations.dart';
import 'package:temgic_pos/features/auth/presentation/models/register/registration_operation_modality.dart';

/// Mapper del formulario del paso 2 del registro.
abstract final class RegistrationEstablishmentFormMapper {
  /// Construye los parámetros a partir del formulario.
  static RegistrationEstablishmentParams? fromForm(FormGroup form) {
    final name =
        (form.control(RegistrationEstablishmentFormController.establishmentNameControl).value as String?)?.trim() ?? '';
    final modalityId = form.control(RegistrationEstablishmentFormController.operationModalityControl).value as int?;
    final modality = RegistrationOperationModality.fromId(modalityId);

    if (name.isEmpty || modality == null) {
      return null;
    }

    final departmentId = form.control(RegistrationEstablishmentFormController.departmentControl).value as int?;
    final municipalityId = form.control(RegistrationEstablishmentFormController.municipalityControl).value as int?;
    final department = findRegistrationDepartment(departmentId);
    final municipality = findRegistrationMunicipality(department, municipalityId);
    final address =
        (form.control(RegistrationEstablishmentFormController.addressControl).value as String?)?.trim() ?? '';
    final phone = (form.control(RegistrationEstablishmentFormController.phoneControl).value as String?)?.trim() ?? '';

    return RegistrationEstablishmentParams(
      name: name,
      department: department?.name,
      municipality: municipality?.name,
      address: address,
      phone: phone,
      operationModality: modality,
      tableManagement:
          form.control(RegistrationEstablishmentFormController.tableManagementControl).value as bool? ?? false,
      inventoryManagement:
          form.control(RegistrationEstablishmentFormController.inventoryManagementControl).value as bool? ?? false,
    );
  }
}

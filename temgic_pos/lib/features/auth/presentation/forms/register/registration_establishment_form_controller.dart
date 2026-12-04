import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario del paso 2 del registro.
abstract final class RegistrationEstablishmentFormController {
  /// Nombre del control del nombre del establecimiento.
  static const establishmentNameControl = 'establishmentName';

  /// Nombre del control del departamento.
  static const departmentControl = 'department';

  /// Nombre del control del municipio.
  static const municipalityControl = 'municipality';

  /// Nombre del control de la dirección.
  static const addressControl = 'address';

  /// Nombre del control del teléfono.
  static const phoneControl = 'phone';

  /// Nombre del control de la modalidad de operación.
  static const operationModalityControl = 'operationModality';

  /// Nombre del control del manejo de mesas.
  static const tableManagementControl = 'tableManagement';

  /// Nombre del control del manejo de inventario.
  static const inventoryManagementControl = 'inventoryManagement';

  /// Construye el formulario del paso 2.
  static FormGroup build() {
    return FormGroup({
      establishmentNameControl: FormControl<String>(
        value: '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      departmentControl: FormControl<int>(),
      municipalityControl: FormControl<int>(),
      addressControl: FormControl<String>(value: ''),
      phoneControl: FormControl<String>(value: ''),
      operationModalityControl: FormControl<int>(validators: [Validators.required]),
      tableManagementControl: FormControl<bool>(value: true),
      inventoryManagementControl: FormControl<bool>(value: true),
    });
  }
}

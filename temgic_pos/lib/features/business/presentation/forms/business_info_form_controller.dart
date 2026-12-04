import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/business/presentation/models/business_info_data.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario de datos del negocio.
abstract final class BusinessInfoFormController {
  /// Nombre del control del nombre comercial.
  static const nameControl = 'name';

  /// Nombre del control del teléfono.
  static const phoneControl = 'phone';

  /// Nombre del control del correo electrónico.
  static const emailControl = 'email';

  /// Nombre del control de la dirección.
  static const addressControl = 'address';

  /// Nombre del control de la ciudad.
  static const cityControl = 'city';

  /// Construye el formulario de datos del negocio.
  static FormGroup build({required List<String> cities, BusinessInfoData? business}) {
    return FormGroup({
      nameControl: FormControl<String>(
        value: business?.name ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      phoneControl: FormControl<String>(
        value: business?.phone ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      emailControl: FormControl<String>(
        value: business?.email ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator), Validators.email],
      ),
      addressControl: FormControl<String>(
        value: business?.address ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      cityControl: FormControl<int>(value: cityOptionId(cities, business?.city), validators: [Validators.required]),
    });
  }

  /// Devuelve el id de opción del dropdown para [city].
  static int? cityOptionId(List<String> cities, String? city) {
    if (city == null) {
      return null;
    }
    for (var index = 0; index < cities.length; index++) {
      if (cities[index] == city) {
        return index + 1;
      }
    }
    return null;
  }
}

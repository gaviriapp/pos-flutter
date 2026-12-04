import 'dart:typed_data';

import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/business/presentation/forms/business_info_form_controller.dart';
import 'package:temgic_pos/features/business/presentation/forms/business_info_params.dart';

/// Mapper del formulario de datos del negocio.
abstract final class BusinessInfoFormMapper {
  /// Extrae los params del formulario.
  static BusinessInfoParams? fromForm(FormGroup form, {required List<String> cities, Uint8List? logo}) {
    final name = (form.control(BusinessInfoFormController.nameControl).value as String? ?? '').trim();
    final phone = (form.control(BusinessInfoFormController.phoneControl).value as String? ?? '').trim();
    final email = (form.control(BusinessInfoFormController.emailControl).value as String? ?? '').trim();
    final address = (form.control(BusinessInfoFormController.addressControl).value as String? ?? '').trim();
    final city = _cityFor(cities, form.control(BusinessInfoFormController.cityControl).value as int?);

    if (name.isEmpty || phone.isEmpty || email.isEmpty || address.isEmpty || city == null) {
      return null;
    }

    return BusinessInfoParams(name: name, logo: logo, phone: phone, email: email, address: address, city: city);
  }

  static String? _cityFor(List<String> cities, int? optionId) {
    if (optionId == null) {
      return null;
    }
    final index = optionId - 1;
    if (index < 0 || index >= cities.length) {
      return null;
    }
    return cities[index];
  }
}

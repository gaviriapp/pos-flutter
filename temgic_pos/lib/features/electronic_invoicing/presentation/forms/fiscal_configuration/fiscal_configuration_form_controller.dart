import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/fiscal_configuration/fiscal_configuration_data.dart';

/// Controlador del formulario de configuración fiscal.
abstract final class FiscalConfigurationFormController {
  /// Nombre del control del rango de numeración.
  static const rangeControl = 'range';

  /// Nombre del control del envío automático por correo.
  static const sendInvoiceByEmailControl = 'sendInvoiceByEmail';

  /// Construye el formulario de configuración fiscal.
  static FormGroup build({required FiscalConfigurationData data}) {
    final initialRangeId = data.ranges.isEmpty ? null : data.ranges.first.id;

    return FormGroup({
      rangeControl: FormControl<int>(value: rangeOptionId(data.ranges, initialRangeId)),
      sendInvoiceByEmailControl: FormControl<bool>(value: data.sendInvoiceByEmail),
    });
  }

  /// Devuelve el id de opción del dropdown para [rangeId].
  static int? rangeOptionId(List<FiscalRangeData> ranges, String? rangeId) {
    if (rangeId == null) {
      return null;
    }
    for (var index = 0; index < ranges.length; index++) {
      if (ranges[index].id == rangeId) {
        return index + 1;
      }
    }
    return null;
  }

  /// Devuelve el rango seleccionado en el formulario.
  static FiscalRangeData? selectedRange(FormGroup form, List<FiscalRangeData> ranges) {
    final optionId = form.control(rangeControl).value as int?;
    final index = (optionId ?? 0) - 1;
    if (index < 0 || index >= ranges.length) {
      return null;
    }
    return ranges[index];
  }
}

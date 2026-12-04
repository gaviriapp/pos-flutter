import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/forms/fiscal_configuration/fiscal_configuration_form_controller.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/forms/fiscal_configuration/fiscal_configuration_params.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/fiscal_configuration/fiscal_configuration_data.dart';

/// Mapper del formulario de configuración fiscal.
abstract final class FiscalConfigurationFormMapper {
  /// Extrae los params del formulario.
  static FiscalConfigurationParams? fromForm(FormGroup form, {required List<FiscalRangeData> ranges}) {
    final selectedRange = FiscalConfigurationFormController.selectedRange(form, ranges);
    if (selectedRange == null) {
      return null;
    }

    return FiscalConfigurationParams(
      rangeId: selectedRange.id,
      sendInvoiceByEmail:
          form.control(FiscalConfigurationFormController.sendInvoiceByEmailControl).value as bool? ?? false,
    );
  }
}

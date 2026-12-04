import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/sales/presentation/forms/additional_fees/additional_fees_form_controller.dart';
import 'package:temgic_pos/features/sales/presentation/forms/additional_fees/additional_fees_params.dart';

/// Mapper del formulario de cobros adicionales.
abstract final class AdditionalFeesFormMapper {
  /// Extrae los params del formulario.
  static AdditionalFeesParams? fromForm(FormGroup form) {
    final packagingEnabled = form.control(AdditionalFeesFormController.packagingEnabledControl).value as bool? ?? false;
    final deliveryEnabled = form.control(AdditionalFeesFormController.deliveryEnabledControl).value as bool? ?? false;
    final packagingFee = form.control(AdditionalFeesFormController.packagingFeeControl).value as int?;
    final packagingMode = form.control(AdditionalFeesFormController.packagingModeControl).value as int?;
    final deliveryFee = form.control(AdditionalFeesFormController.deliveryFeeControl).value as int?;

    if (packagingEnabled && (packagingFee == null || packagingMode == null)) {
      return null;
    }
    if (deliveryEnabled && deliveryFee == null) {
      return null;
    }

    final allowDeliveryAdjustment =
        form.control(AdditionalFeesFormController.allowDeliveryAdjustmentControl).value as bool? ?? false;

    return AdditionalFeesParams(
      packagingEnabled: packagingEnabled,
      packagingFee: packagingFee ?? 0,
      packagingMode: packagingMode ?? AdditionalFeesFormController.packagingModePerUnit,
      deliveryEnabled: deliveryEnabled,
      deliveryFee: deliveryFee ?? 0,
      allowDeliveryAdjustment: deliveryEnabled && allowDeliveryAdjustment,
    );
  }
}

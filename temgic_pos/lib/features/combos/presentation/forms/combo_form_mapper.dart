import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/combos/domain/entities/combo.dart';
import 'package:temgic_pos/features/combos/presentation/forms/combo_form_controller.dart';
import 'package:temgic_pos/features/combos/presentation/forms/combo_params.dart';

/// Mapper del formulario de combo.
abstract final class ComboFormMapper {
  /// Extrae los params del formulario.
  static ComboParams? fromForm(FormGroup form) {
    final name = (form.control(ComboFormController.nameControl).value as String? ?? '').trim();
    final price = form.control(ComboFormController.priceControl).value as int?;

    if (name.isEmpty || price == null || price < 1) {
      return null;
    }

    final items = <ComboItem>[];
    for (final control in ComboFormController.items(form).controls) {
      final group = control as FormGroup;
      final productId = group.control(ComboFormController.productIdControl).value as String?;
      final quantity = group.control(ComboFormController.quantityControl).value as int?;

      if (productId == null || productId.isEmpty || quantity == null || quantity < 1) {
        return null;
      }

      items.add(ComboItem(productId: productId, quantity: quantity));
    }

    if (items.isEmpty) {
      return null;
    }

    return ComboParams(
      name: name,
      price: price,
      active: form.control(ComboFormController.activeControl).value as bool? ?? true,
      items: items,
    );
  }
}

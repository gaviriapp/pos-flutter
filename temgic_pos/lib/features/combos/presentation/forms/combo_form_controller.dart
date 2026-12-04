import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/combos/domain/entities/combo.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario de combo.
abstract final class ComboFormController {
  /// Nombre del control del nombre del combo.
  static const nameControl = 'name';

  /// Nombre del control del precio.
  static const priceControl = 'price';

  /// Nombre del control de estado activo.
  static const activeControl = 'active';

  /// Nombre del control del arreglo de productos incluidos.
  static const itemsControl = 'items';

  /// Nombre del control del producto dentro de cada ítem.
  static const productIdControl = 'productId';

  /// Nombre del control de cantidad dentro de cada ítem.
  static const quantityControl = 'quantity';

  /// Construye el formulario de combo.
  static FormGroup build({Combo? combo}) {
    return FormGroup({
      nameControl: FormControl<String>(
        value: combo?.name ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      priceControl: FormControl<int>(value: combo?.price, validators: [Validators.required, Validators.min(1)]),
      activeControl: FormControl<bool>(value: combo?.active ?? true),
      itemsControl: FormArray<Map<String, Object?>>(
        [for (final item in combo?.items ?? const <ComboItem>[]) _itemGroup(item)],
        validators: [Validators.minLength(1)],
      ),
    });
  }

  /// Devuelve el arreglo de productos incluidos.
  static FormArray<Map<String, Object?>> items(FormGroup form) =>
      form.control(itemsControl) as FormArray<Map<String, Object?>>;

  /// Agrega un producto al combo o incrementa su cantidad si ya existe.
  static void addProduct(FormGroup form, Product product) {
    final array = items(form);

    for (final control in array.controls) {
      final group = control as FormGroup;
      if (group.control(productIdControl).value == product.id) {
        final quantity = group.control(quantityControl) as FormControl<int>;
        quantity.value = (quantity.value ?? 1) + 1;
        array.updateValueAndValidity();
        return;
      }
    }

    array
      ..add(_itemGroup(ComboItem(productId: product.id, quantity: 1)))
      ..updateValueAndValidity();
  }

  /// Elimina un producto del combo.
  static void removeProduct(FormGroup form, String productId) {
    final array = items(form);
    final index = array.controls.indexWhere(
      (control) => (control as FormGroup).control(productIdControl).value == productId,
    );

    if (index < 0) {
      return;
    }

    array
      ..removeAt(index)
      ..updateValueAndValidity();
  }

  /// Actualiza la cantidad de un producto del combo.
  static void updateQuantity(FormGroup form, String productId, int quantity) {
    final array = items(form);

    for (final control in array.controls) {
      final group = control as FormGroup;
      if (group.control(productIdControl).value == productId) {
        group.control(quantityControl).value = quantity;
        array.updateValueAndValidity();
        return;
      }
    }
  }

  static FormGroup _itemGroup(ComboItem item) {
    return FormGroup({
      productIdControl: FormControl<String>(value: item.productId),
      quantityControl: FormControl<int>(value: item.quantity, validators: [Validators.required, Validators.min(1)]),
    });
  }
}

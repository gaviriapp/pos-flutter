import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario de producto.
abstract final class ProductFormController {
  /// Nombre del control del nombre del producto.
  static const nameControl = 'name';

  /// Nombre del control de la categoría.
  static const categoryControl = 'category';

  /// Nombre del control del precio.
  static const priceControl = 'price';

  /// Nombre del control de la descripción.
  static const descriptionControl = 'description';

  /// Nombre del control de estado activo.
  static const activeControl = 'active';

  /// Construye el formulario de producto.
  static FormGroup build({required List<ProductCategory> categories, Product? product}) {
    return FormGroup({
      nameControl: FormControl<String>(
        value: product?.name ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      categoryControl: FormControl<int>(
        value: categoryOptionId(categories, product?.categoryId),
        validators: [Validators.required],
      ),
      priceControl: FormControl<int>(value: product?.price, validators: [Validators.required, Validators.min(1)]),
      descriptionControl: FormControl<String>(value: product?.description ?? ''),
      activeControl: FormControl<bool>(value: product?.active ?? true),
    });
  }

  /// Devuelve el id de opción del dropdown para [categoryId].
  static int? categoryOptionId(List<ProductCategory> categories, String? categoryId) {
    if (categoryId == null) {
      return null;
    }
    for (var index = 0; index < categories.length; index++) {
      if (categories[index].id == categoryId) {
        return index + 1;
      }
    }
    return null;
  }
}

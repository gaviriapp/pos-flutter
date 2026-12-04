import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/products/presentation/forms/product_form_controller.dart';
import 'package:temgic_pos/features/products/presentation/forms/product_params.dart';

/// Mapper del formulario de producto.
abstract final class ProductFormMapper {
  /// Extrae los params del formulario.
  static ProductParams? fromForm(FormGroup form, {required List<ProductCategory> categories}) {
    final name = (form.control(ProductFormController.nameControl).value as String? ?? '').trim();
    final categoryId = _categoryIdFor(categories, form.control(ProductFormController.categoryControl).value as int?);
    final price = form.control(ProductFormController.priceControl).value as int?;

    if (name.isEmpty || categoryId == null || price == null) {
      return null;
    }

    return ProductParams(
      name: name,
      categoryId: categoryId,
      price: price,
      description: (form.control(ProductFormController.descriptionControl).value as String? ?? '').trim(),
      active: form.control(ProductFormController.activeControl).value as bool? ?? true,
    );
  }

  static String? _categoryIdFor(List<ProductCategory> categories, int? optionId) {
    if (optionId == null) {
      return null;
    }
    final index = optionId - 1;
    if (index < 0 || index >= categories.length) {
      return null;
    }
    return categories[index].id;
  }
}

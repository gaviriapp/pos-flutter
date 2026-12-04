import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/categories/presentation/forms/category_form_controller.dart';
import 'package:temgic_pos/features/categories/presentation/forms/category_params.dart';

/// Mapper del formulario de categoría.
abstract final class CategoryFormMapper {
  /// Extrae los params del formulario.
  static CategoryParams? fromForm(FormGroup form) {
    final name = (form.control(CategoryFormController.nameControl).value as String? ?? '').trim();
    if (name.isEmpty) {
      return null;
    }

    return CategoryParams(
      name: name,
      active: form.control(CategoryFormController.activeControl).value as bool? ?? true,
    );
  }
}

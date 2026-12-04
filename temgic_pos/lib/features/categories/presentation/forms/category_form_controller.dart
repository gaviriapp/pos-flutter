import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/shared/forms/required_trimmed_validator.dart';

/// Controlador del formulario de categoría.
abstract final class CategoryFormController {
  /// Nombre del control del nombre de la categoría.
  static const nameControl = 'name';

  /// Nombre del control de estado activo.
  static const activeControl = 'active';

  /// Construye el formulario de categoría.
  static FormGroup build({ProductCategory? category}) {
    return FormGroup({
      nameControl: FormControl<String>(
        value: category?.name ?? '',
        validators: [Validators.delegate(requiredTrimmedValidator)],
      ),
      activeControl: FormControl<bool>(value: category?.active ?? true),
    });
  }
}

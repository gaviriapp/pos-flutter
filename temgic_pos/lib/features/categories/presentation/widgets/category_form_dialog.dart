import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/categories/presentation/forms/forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Modal para crear o editar una categoría del catálogo.
class CategoryFormDialog extends StatefulWidget {
  /// Crea el [CategoryFormDialog].
  const new({required this.category, required this.onClose, required this.onSave, super.key});

  /// Categoría a editar. Si es null, se crea una nueva.
  final ProductCategory? category;

  /// Callback para cerrar el modal.
  final VoidCallback onClose;

  /// Callback al guardar.
  final ValueChanged<CategoryParams> onSave;

  /// Abre el modal y devuelve los params guardados.
  static Future<CategoryParams?> show(BuildContext context, {ProductCategory? category}) {
    return TmDialog.showContent<CategoryParams>(
      context,
      maxWidth: 560,
      barrierDismissible: false,
      content: CategoryFormDialog(
        category: category,
        onClose: () => Navigator.of(context, rootNavigator: true).pop(),
        onSave: (params) => Navigator.of(context, rootNavigator: true).pop(params),
      ),
    );
  }

  @override
  State<CategoryFormDialog> createState() => _CategoryFormDialogState();
}

class _CategoryFormDialogState extends State<CategoryFormDialog> {
  late final FormGroup _form;

  bool get _isEditing => widget.category != null;

  @override
  void initState() {
    super.initState();
    _form = CategoryFormController.build(category: widget.category);
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _save() {
    _form.markAllAsTouched();
    if (_form.invalid) {
      return;
    }

    final params = CategoryFormMapper.fromForm(_form);
    if (params == null) {
      return;
    }

    widget.onSave(params);
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ColoredBox(
      color: colors.background,
      child: Padding(
        padding: const EdgeInsets.all(TmSpacing.lg),
        child: ReactiveForm(
          formGroup: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _isEditing ? 'Editar categoría' : 'Crear categoría',
                          style: tm.textTheme.headingLG.copyWith(
                            fontWeight: TmFontWeights.bold,
                            color: colors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: TmSpacing.xxs),
                        Text(
                          _isEditing
                              ? 'Actualiza el nombre y estado de la categoría.'
                              : 'Organiza tus productos en una categoría.',
                          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  TmIconButton(icon: Icons.close, tooltip: 'Cerrar', onPressed: widget.onClose),
                ],
              ),
              const SizedBox(height: TmSpacing.lg),
              TmInput<String>(
                formControlName: CategoryFormController.nameControl,
                labelText: 'Nombre de la categoría',
                hintText: 'Ej. Hamburguesas',
                validationMessages: {ValidationMessage.required: (_) => 'Ingresa el nombre de la categoría.'},
              ),
              const SizedBox(height: TmSpacing.md),
              const TmSwitch(formControlName: CategoryFormController.activeControl, label: 'Activa'),
              const SizedBox(height: TmSpacing.lg),
              ReactiveFormConsumer(
                builder: (context, form, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: TmButton(
                          label: 'Cancelar',
                          variant: TmButtonVariant.outlined,
                          onPressed: widget.onClose,
                        ),
                      ),
                      const SizedBox(width: TmSpacing.md),
                      Expanded(
                        child: TmButton(
                          label: _isEditing ? 'Guardar cambios' : 'Crear categoría',
                          onPressed: form.valid ? _save : null,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

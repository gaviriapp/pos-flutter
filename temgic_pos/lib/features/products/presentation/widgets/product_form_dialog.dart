import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_pos/features/products/presentation/forms/forms.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Modal para crear o editar un producto del catálogo.
class ProductFormDialog extends StatefulWidget {
  /// Crea el [ProductFormDialog].
  const new({required this.categories, required this.onClose, required this.onSave, this.product, super.key});

  /// Categorías disponibles.
  final List<ProductCategory> categories;

  /// Producto a editar. Si es null, se crea uno nuevo.
  final Product? product;

  /// Callback para cerrar el modal.
  final VoidCallback onClose;

  /// Callback al guardar.
  final ValueChanged<ProductParams> onSave;

  /// Abre el modal y devuelve los params guardados.
  static Future<ProductParams?> show(
    BuildContext context, {
    required List<ProductCategory> categories,
    Product? product,
  }) {
    return TmDialog.showContent<ProductParams>(
      context,
      maxWidth: 640,
      barrierDismissible: false,
      content: ProductFormDialog(
        categories: categories,
        product: product,
        onClose: () => Navigator.of(context, rootNavigator: true).pop(),
        onSave: (params) => Navigator.of(context, rootNavigator: true).pop(params),
      ),
    );
  }

  @override
  State<ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends State<ProductFormDialog> {
  late final FormGroup _form;

  bool get _isEditing => widget.product != null;

  List<TmSelectItem> get _categoryItems => [
    for (var index = 0; index < widget.categories.length; index++)
      TmSelectItem(id: index + 1, name: widget.categories[index].name),
  ];

  @override
  void initState() {
    super.initState();
    _form = ProductFormController.build(product: widget.product, categories: widget.categories);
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

    final params = ProductFormMapper.fromForm(_form, categories: widget.categories);
    if (params == null) {
      return;
    }

    widget.onSave(params);
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return SizedBox(
      width: double.infinity,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
        child: ColoredBox(
          color: colors.background,
          child: ReactiveForm(
            formGroup: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.lg, TmSpacing.lg, TmSpacing.md),
                  child: _ProductDialogHeader(isEditing: _isEditing, onClose: widget.onClose),
                ),
                Divider(height: 1, color: colors.divider),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TmInput<String>(
                          formControlName: ProductFormController.nameControl,
                          labelText: 'Nombre del producto *',
                          hintText: 'Ej. Hamburguesa clásica',
                          validationMessages: {ValidationMessage.required: (_) => 'Ingresa el nombre del producto.'},
                        ),
                        const SizedBox(height: TmSpacing.md),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TmDropdown(
                                formControlName: ProductFormController.categoryControl,
                                labelText: 'Categoría *',
                                hint: 'Selecciona una categoría',
                                items: _categoryItems,
                                validationMessages: {ValidationMessage.required: (_) => 'Selecciona una categoría.'},
                              ),
                            ),
                            const SizedBox(width: TmSpacing.md),
                            Expanded(
                              child: TmNumberInput(
                                formControlName: ProductFormController.priceControl,
                                labelText: 'Precio de venta *',
                                hintText: '0',
                                prefixIcon: SizedBox(
                                  width: 40,
                                  child: Center(
                                    child: Text(
                                      r'$',
                                      style: tm.textTheme.bodyRegular.copyWith(color: colors.textSecondary),
                                    ),
                                  ),
                                ),
                                validationMessages: {
                                  ValidationMessage.required: (_) => 'Ingresa el precio de venta.',
                                  ValidationMessage.min: (_) => 'El precio debe ser mayor a 0.',
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: TmSpacing.md),
                        const TmTextArea(
                          formControlName: ProductFormController.descriptionControl,
                          labelText: 'Descripción (opcional)',
                          hintText: 'Ingredientes o detalles del producto',
                        ),
                        const SizedBox(height: TmSpacing.md),
                        const TmSwitch(
                          formControlName: ProductFormController.activeControl,
                          label: 'Producto activo',
                          helperText: 'Visible en la carta',
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.lg),
                  child: ReactiveFormConsumer(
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
                            child: TmButton(label: 'Guardar producto', onPressed: form.valid ? _save : null),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Cabecera del modal de producto.
class _ProductDialogHeader extends StatelessWidget {
  const new({required this.isEditing, required this.onClose});

  final bool isEditing;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: TmSizes.controlLg,
          height: TmSizes.controlLg,
          decoration: BoxDecoration(color: colors.primarySubtle, borderRadius: BorderRadius.circular(TmRadius.lg)),
          child: Icon(Icons.inventory_2_outlined, size: TmSizes.iconLg, color: colors.primary),
        ),
        const SizedBox(width: TmSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEditing ? 'Editar producto' : 'Nuevo producto',
                style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                isEditing ? 'Actualiza los datos del producto.' : 'Agrega un producto a tu carta.',
                style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        TmIconButton(icon: Icons.close, tooltip: 'Cerrar', onPressed: onClose),
      ],
    );
  }
}

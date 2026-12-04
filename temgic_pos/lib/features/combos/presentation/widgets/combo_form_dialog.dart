import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/categories/domain/entities/product_category.dart';
import 'package:temgic_pos/features/combos/domain/entities/combo.dart';
import 'package:temgic_pos/features/combos/presentation/forms/forms.dart';
import 'package:temgic_pos/features/combos/presentation/widgets/combo_product_picker.dart';
import 'package:temgic_pos/features/combos/presentation/widgets/combo_products_table.dart';
import 'package:temgic_pos/features/products/domain/entities/product.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Modal para crear o editar un combo.
class ComboFormDialog extends StatefulWidget {
  /// Crea el modal.
  const new({
    required this.products,
    required this.categories,
    required this.onClose,
    required this.onSave,
    this.combo,
    super.key,
  });

  /// Productos disponibles para componer el combo.
  final List<Product> products;

  /// Categorías del catálogo.
  final List<ProductCategory> categories;

  /// Combo a editar. Si es null, se crea uno nuevo.
  final Combo? combo;

  /// Callback para cerrar el modal.
  final VoidCallback onClose;

  /// Callback al guardar.
  final ValueChanged<ComboParams> onSave;

  /// Abre el modal y devuelve los params guardados.
  static Future<ComboParams?> show(
    BuildContext context, {
    required List<Product> products,
    required List<ProductCategory> categories,
    Combo? combo,
  }) {
    return TmDialog.showContent<ComboParams>(
      context,
      maxWidth: 960,
      barrierDismissible: false,
      content: ComboFormDialog(
        products: products,
        categories: categories,
        combo: combo,
        onClose: () => Navigator.of(context, rootNavigator: true).pop(),
        onSave: (params) => Navigator.of(context, rootNavigator: true).pop(params),
      ),
    );
  }

  @override
  State<ComboFormDialog> createState() => _ComboFormDialogState();
}

class _ComboFormDialogState extends State<ComboFormDialog> {
  late final FormGroup _form;
  late final Map<String, Product> _productsById;
  late final Map<String, String> _categoryNames;

  bool get _isEditing => widget.combo != null;

  @override
  void initState() {
    super.initState();
    _form = ComboFormController.build(combo: widget.combo);
    _productsById = {for (final product in widget.products) product.id: product};
    _categoryNames = {for (final category in widget.categories) category.id: category.name};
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

    final params = ComboFormMapper.fromForm(_form);
    if (params == null) {
      return;
    }

    widget.onSave(params);
  }

  void _addProduct(Product product) {
    ComboFormController.addProduct(_form, product);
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
            child: ReactiveFormConsumer(
              builder: (context, form, child) {
                final items = ComboFormController.items(form);
                final itemGroups = items.controls.cast<FormGroup>().toList();
                final includedProductIds = {
                  for (final item in itemGroups) item.control(ComboFormController.productIdControl).value as String,
                };

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.lg, TmSpacing.lg, TmSpacing.md),
                      child: _ComboDialogHeader(isEditing: _isEditing, onClose: widget.onClose),
                    ),
                    Divider(height: 1, color: colors.divider),
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: TmInput<String>(
                                    formControlName: ComboFormController.nameControl,
                                    labelText: 'Nombre del combo *',
                                    hintText: 'Ej. Combo clásico',
                                    validationMessages: {
                                      ValidationMessage.required: (_) => 'Ingresa el nombre del combo.',
                                    },
                                  ),
                                ),
                                const SizedBox(width: TmSpacing.md),
                                Expanded(
                                  flex: 2,
                                  child: TmNumberInput(
                                    formControlName: ComboFormController.priceControl,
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
                                const SizedBox(width: TmSpacing.md),
                                SizedBox(
                                  width: 160,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Estado',
                                        style: tm.textTheme.bodySMMedium.copyWith(color: colors.textSecondary),
                                      ),
                                      const SizedBox(height: TmSpacing.xs),
                                      const TmSwitch(
                                        formControlName: ComboFormController.activeControl,
                                        label: 'Activo',
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: TmSpacing.lg),
                            Text(
                              'Productos incluidos',
                              style: tm.textTheme.subheadingSM.copyWith(
                                fontWeight: TmFontWeights.semiBold,
                                color: colors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: TmSpacing.xxs),
                            Text(
                              'Selecciona los productos que forman parte del combo.',
                              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                            ),
                            const SizedBox(height: TmSpacing.md),
                            ComboProductPicker(
                              products: widget.products,
                              categoryNames: _categoryNames,
                              excludedProductIds: includedProductIds,
                              onAdd: _addProduct,
                            ),
                            const SizedBox(height: TmSpacing.md),
                            ComboProductsTable(
                              items: itemGroups,
                              productsById: _productsById,
                              categoryNames: _categoryNames,
                              onQuantityChanged: (productId, quantity) =>
                                  ComboFormController.updateQuantity(form, productId, quantity),
                              onRemove: (productId) => ComboFormController.removeProduct(form, productId),
                            ),
                            const SizedBox(height: TmSpacing.sm),
                            Text(
                              'Puedes agregar tantos productos como necesites.',
                              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                            ),
                            const SizedBox(height: TmSpacing.lg),
                            Row(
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
                                    label: _isEditing ? 'Guardar cambios' : 'Crear combo',
                                    onPressed: form.valid ? _save : null,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// Cabecera del modal de combo.
class _ComboDialogHeader extends StatelessWidget {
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
          child: Icon(Icons.lunch_dining_outlined, size: TmSizes.iconLg, color: colors.primary),
        ),
        const SizedBox(width: TmSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEditing ? 'Editar combo' : 'Crear combo',
                style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                isEditing
                    ? 'Actualiza los productos y el precio del combo.'
                    : 'Agrega productos y define el precio del combo.',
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

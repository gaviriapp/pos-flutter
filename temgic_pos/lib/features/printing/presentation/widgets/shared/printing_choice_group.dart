import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Opción de un grupo de selección de impresión.
class PrintingChoiceItem {
  /// Crea la opción.
  const new({required this.value, required this.label});

  /// Valor de la opción.
  final int value;

  /// Texto visible.
  final String label;
}

/// Grupo de opciones con estilo de caja seleccionable.
class PrintingChoiceGroup extends StatelessWidget {
  /// Crea el grupo.
  const new({
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.horizontalPadding = TmSpacing.xl,
    super.key,
  });

  /// Opciones disponibles.
  final List<PrintingChoiceItem> items;

  /// Valor seleccionado.
  final int? selectedValue;

  /// Callback al seleccionar una opción.
  final ValueChanged<int> onChanged;

  /// Padding horizontal de cada opción.
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < items.length; index++) ...[
          if (index > 0) const SizedBox(width: TmSpacing.sm),
          _ChoiceOption(
            item: items[index],
            selected: items[index].value == selectedValue,
            horizontalPadding: horizontalPadding,
            onTap: () => onChanged(items[index].value),
          ),
        ],
      ],
    );
  }
}

/// Opción individual del grupo.
class _ChoiceOption extends StatelessWidget {
  const new({required this.item, required this.selected, required this.horizontalPadding, required this.onTap});

  final PrintingChoiceItem item;
  final bool selected;
  final double horizontalPadding;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Material(
      color: selected ? colors.primarySubtle : colors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(TmRadius.sm),
        side: BorderSide(color: selected ? colors.primary : colors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: TmSizes.controlSm,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Center(
              child: Text(
                item.label,
                style: tm.textTheme.bodySMMedium.copyWith(
                  fontWeight: selected ? TmFontWeights.semiBold : TmFontWeights.medium,
                  color: selected ? colors.primary : colors.textPrimary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

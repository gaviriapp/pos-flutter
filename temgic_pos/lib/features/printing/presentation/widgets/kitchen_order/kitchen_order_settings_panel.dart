import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/kitchen_order/forms.dart';
import 'package:temgic_pos/features/printing/presentation/models/kitchen_order_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_choice_group.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_form_footer.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_printer_selector.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_toggle_row.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tarjeta de configuración de la comanda de cocina.
class KitchenOrderSettingsPanel extends StatelessWidget {
  /// Crea el panel.
  const new({required this.printers, required this.onDiscard, required this.onSave, super.key});

  /// Impresoras disponibles.
  final List<PrinterConfigData> printers;

  /// Callback para descartar cambios.
  final VoidCallback onDiscard;

  /// Callback para guardar cambios.
  final VoidCallback onSave;

  List<PrintingChoiceItem> get _textSizeItems => [
    for (final size in KitchenOrderTextSize.values)
      PrintingChoiceItem(value: KitchenOrderFormController.textSizeOptionId(size), label: size.label),
  ];

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          PrintingPrinterSelector(
            title: 'Impresora de la comanda',
            printers: printers,
            controlName: KitchenOrderFormController.printerControl,
          ),
          Divider(height: TmSpacing.xl, color: colors.divider),
          Text(
            'Formato de la comanda',
            style: tm.textTheme.bodySemiBold.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
          const SizedBox(height: TmSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Text('Tamaño del texto', style: tm.textTheme.bodyRegular.copyWith(color: colors.textPrimary)),
              ),
              const SizedBox(width: TmSpacing.md),
              ReactiveFormConsumer(
                builder: (context, form, child) {
                  final selected = form.control(KitchenOrderFormController.textSizeControl).value as int?;

                  return PrintingChoiceGroup(
                    items: _textSizeItems,
                    selectedValue: selected,
                    horizontalPadding: TmSpacing.md,
                    onChanged: (value) => form.control(KitchenOrderFormController.textSizeControl).value = value,
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: TmSpacing.md),
          const PrintingToggleRow(
            label: 'Agrupar productos iguales',
            description: 'Solo se juntan los mismos ítems.',
            controlName: KitchenOrderFormController.groupSameProductsControl,
          ),
          const PrintingToggleRow(
            label: 'Resaltar notas de preparación',
            description: 'Las notas siempre se imprimen.',
            controlName: KitchenOrderFormController.highlightPreparationNotesControl,
          ),
          const PrintingToggleRow(
            label: 'Mostrar quién tomó el pedido',
            controlName: KitchenOrderFormController.showOrderTakerControl,
          ),
          Divider(height: TmSpacing.xl, color: colors.divider),
          PrintingFormFooter(onDiscard: onDiscard, onSave: onSave),
        ],
      ),
    );
  }
}

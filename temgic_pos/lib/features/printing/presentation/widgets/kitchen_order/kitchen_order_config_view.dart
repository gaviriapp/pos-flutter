import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/kitchen_order/forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/shared/printer_selection.dart';
import 'package:temgic_pos/features/printing/presentation/models/kitchen_order_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/mock_kitchen_order_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/mock_kitchen_order_preview_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/kitchen_order/kitchen_order_preview.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/kitchen_order/kitchen_order_settings_panel.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_preview_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Configuración de la comanda de cocina.
class KitchenOrderConfigView extends StatefulWidget {
  /// Crea la vista.
  const new({required this.printers, super.key});

  /// Impresoras disponibles.
  final List<PrinterConfigData> printers;

  @override
  State<KitchenOrderConfigView> createState() => _KitchenOrderConfigViewState();
}

class _KitchenOrderConfigViewState extends State<KitchenOrderConfigView> {
  late final FormGroup _form;
  KitchenOrderConfigData _savedConfig = mockKitchenOrderConfig;

  @override
  void initState() {
    super.initState();
    _form = KitchenOrderFormController.build(printers: widget.printers, config: _savedConfig);
  }

  @override
  void didUpdateWidget(covariant KitchenOrderConfigView oldWidget) {
    super.didUpdateWidget(oldWidget);
    final control = _form.control(KitchenOrderFormController.printerControl);
    final optionId = control.value as int?;
    if (optionId != null && optionId > widget.printers.length) {
      control.value = widget.printers.isEmpty ? null : 1;
    }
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

    final params = KitchenOrderFormMapper.fromForm(_form, printers: widget.printers);
    if (params == null) {
      return;
    }

    setState(() {
      _savedConfig = KitchenOrderConfigData(
        printerId: params.printerId,
        textSize: params.textSize,
        groupSameProducts: params.groupSameProducts,
        highlightPreparationNotes: params.highlightPreparationNotes,
        showOrderTaker: params.showOrderTaker,
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Configuración de la comanda guardada.')));
  }

  void _discard() {
    _form.reset(
      value: KitchenOrderFormController.valuesFor(printers: widget.printers, config: _savedConfig),
    );
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cambios descartados.')));
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: SingleChildScrollView(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: KitchenOrderSettingsPanel(printers: widget.printers, onDiscard: _discard, onSave: _save),
            ),
            const SizedBox(width: TmSpacing.md),
            Expanded(
              child: ReactiveFormConsumer(
                builder: (context, form, child) {
                  final printer = PrinterSelection.forOption(
                    widget.printers,
                    form.control(KitchenOrderFormController.printerControl).value as int?,
                  );
                  final textSize = KitchenOrderFormController.textSizeForOption(
                    form.control(KitchenOrderFormController.textSizeControl).value as int?,
                  );

                  return PrintingPreviewPanel(
                    title: 'Vista previa de la comanda',
                    paperWidthMm: printer?.paperWidthMm ?? KitchenOrderFormController.fallbackPaperWidthMm,
                    child: KitchenOrderPreview(
                      data: mockKitchenOrderPreview,
                      textSize: textSize ?? KitchenOrderTextSize.large,
                      groupSameProducts:
                          form.control(KitchenOrderFormController.groupSameProductsControl).value as bool? ?? false,
                      highlightPreparationNotes:
                          form.control(KitchenOrderFormController.highlightPreparationNotesControl).value as bool? ??
                          false,
                      showOrderTaker:
                          form.control(KitchenOrderFormController.showOrderTakerControl).value as bool? ?? false,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

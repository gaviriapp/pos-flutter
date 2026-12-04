import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/shared/printer_selection.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/paper_width_chip.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Selector de impresora con chip de ancho.
class PrintingPrinterSelector extends StatelessWidget {
  /// Crea el selector.
  const new({
    required this.title,
    required this.printers,
    required this.controlName,
    this.hint = 'Selecciona una impresora',
    this.validationMessage = 'Selecciona una impresora.',
    super.key,
  });

  /// Título del bloque.
  final String title;

  /// Impresoras disponibles.
  final List<PrinterConfigData> printers;

  /// Nombre del control del formulario.
  final String controlName;

  /// Texto de placeholder del dropdown.
  final String hint;

  /// Mensaje de validación.
  final String validationMessage;

  List<TmSelectItem> get _printerItems => [
    for (var index = 0; index < printers.length; index++) TmSelectItem(id: index + 1, name: printers[index].name),
  ];

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.md),
        Row(
          children: [
            Expanded(
              child: TmDropdown(
                formControlName: controlName,
                hint: hint,
                items: _printerItems,
                validationMessages: {ValidationMessage.required: (_) => validationMessage},
              ),
            ),
            const SizedBox(width: TmSpacing.md),
            ReactiveFormConsumer(
              builder: (context, form, child) {
                final printer = PrinterSelection.forOption(printers, form.control(controlName).value as int?);
                return PaperWidthChip(paperWidthMm: printer?.paperWidthMm);
              },
            ),
          ],
        ),
      ],
    );
  }
}

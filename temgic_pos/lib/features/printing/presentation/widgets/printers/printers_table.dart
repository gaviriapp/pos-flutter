import 'package:flutter/material.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tabla del listado de impresoras.
class PrintersTable extends StatelessWidget {
  /// Crea la tabla.
  const new({required this.printers, required this.onTestPrint, required this.onEdit, super.key});

  /// Impresoras visibles.
  final List<PrinterConfigData> printers;

  /// Callback para imprimir una prueba.
  final ValueChanged<PrinterConfigData> onTestPrint;

  /// Callback para editar una impresora.
  final ValueChanged<PrinterConfigData> onEdit;

  @override
  Widget build(BuildContext context) {
    return TmTable(
      columns: const [
        TmTableColumn(label: 'Nombre', flex: 3),
        TmTableColumn(label: 'Ancho de papel', flex: 2),
        TmTableColumn(label: 'Acciones', flex: 3),
      ],
      rows: [
        for (final printer in printers)
          TmTableRow(
            cells: [
              _PrinterNameCell(printer: printer),
              _PrinterPaperWidthCell(paperWidthMm: printer.paperWidthMm),
              _PrinterActionsCell(printer: printer, onTestPrint: onTestPrint, onEdit: onEdit),
            ],
          ),
      ],
    );
  }
}

/// Nombre de la impresora con su ícono.
class _PrinterNameCell extends StatelessWidget {
  const new({required this.printer});

  final PrinterConfigData printer;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Icon(Icons.print_outlined, size: TmSizes.iconLg, color: colors.primary),
        const SizedBox(width: TmSpacing.xs),
        Flexible(
          child: Text(
            printer.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: tm.textTheme.bodySMMedium.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
          ),
        ),
      ],
    );
  }
}

/// Ancho de papel de la impresora.
class _PrinterPaperWidthCell extends StatelessWidget {
  const new({required this.paperWidthMm});

  final int paperWidthMm;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text('$paperWidthMm mm', style: tm.textTheme.bodySM.copyWith(color: tm.colors.textPrimary));
  }
}

/// Acciones de la impresora.
class _PrinterActionsCell extends StatelessWidget {
  const new({required this.printer, required this.onTestPrint, required this.onEdit});

  final PrinterConfigData printer;
  final ValueChanged<PrinterConfigData> onTestPrint;
  final ValueChanged<PrinterConfigData> onEdit;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.end,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: TmSpacing.sm,
        runSpacing: TmSpacing.xs,
        children: [
          TmButton(
            label: 'Imprimir prueba',
            variant: TmButtonVariant.outlined,
            size: TmButtonSize.small,
            onPressed: () => onTestPrint(printer),
          ),
          TmButton(label: 'Editar', size: TmButtonSize.small, onPressed: () => onEdit(printer)),
        ],
      ),
    );
  }
}

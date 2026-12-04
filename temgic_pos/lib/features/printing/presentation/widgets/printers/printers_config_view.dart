import 'package:flutter/material.dart';
import 'package:temgic_pos/features/printing/presentation/forms/printers/printer_params.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/printers/printer_form_dialog.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/printers/printers_table.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Vista general de configuración de impresoras.
class PrintersConfigView extends StatelessWidget {
  /// Crea la vista.
  const new({required this.printers, required this.onCreatePrinter, required this.onUpdatePrinter, super.key});

  /// Impresoras configuradas.
  final List<PrinterConfigData> printers;

  /// Callback para crear una impresora.
  final ValueChanged<PrinterParams> onCreatePrinter;

  /// Callback para actualizar una impresora.
  final void Function(String id, PrinterParams params) onUpdatePrinter;

  Future<void> _openCreatePrinter(BuildContext context) async {
    final params = await PrinterFormDialog.show(context);
    if (!context.mounted || params == null) {
      return;
    }

    onCreatePrinter(params);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Impresora agregada.')));
  }

  Future<void> _openEditPrinter(BuildContext context, PrinterConfigData printer) async {
    final params = await PrinterFormDialog.show(context, printer: printer);
    if (!context.mounted || params == null) {
      return;
    }

    onUpdatePrinter(printer.id, params);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Impresora actualizada.')));
  }

  void _showPendingAction(BuildContext context, String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$action: pendiente de implementar.')));
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return SingleChildScrollView(
      child: ContentPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _PrintersConfigHeader(onAddPrinter: () => _openCreatePrinter(context)),
            const SizedBox(height: TmSpacing.md),
            if (printers.isEmpty)
              const TmEmptyState(
                icon: Icons.print_disabled_outlined,
                title: 'Sin impresoras',
                description: 'Agrega una impresora para empezar.',
              )
            else
              PrintersTable(
                printers: printers,
                onTestPrint: (_) => _showPendingAction(context, 'Imprimir prueba'),
                onEdit: (printer) => _openEditPrinter(context, printer),
              ),
            const SizedBox(height: TmSpacing.sm),
            Text(
              'Asigna cada impresora desde Recibo de venta o Comanda de cocina.',
              style: tm.textTheme.bodySM.copyWith(color: tm.colors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

/// Encabezado de la tarjeta de impresoras.
class _PrintersConfigHeader extends StatelessWidget {
  const new({required this.onAddPrinter});

  final VoidCallback onAddPrinter;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Impresoras',
                style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                'Configura el ancho de papel y prueba cada impresora.',
                style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
              ),
            ],
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        TmButton(label: 'Agregar impresora', prefixIcon: const Icon(Icons.add), onPressed: onAddPrinter),
      ],
    );
  }
}

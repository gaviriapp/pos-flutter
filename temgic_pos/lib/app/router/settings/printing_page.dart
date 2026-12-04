import 'package:flutter/material.dart';
import 'package:temgic_pos/features/printing/presentation/forms/printers/forms.dart';
import 'package:temgic_pos/features/printing/presentation/models/mock_printers_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/kitchen_order/kitchen_order_config_view.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/printers/printers_config_view.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/sales_receipt/sales_receipt_config_view.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pestañas de configuración de impresión.
enum PrintingTab { general, salesReceipt, kitchenOrder }

/// Impresión.
class PrintingPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'settingsPrinting';

  /// Creates the [PrintingPage].
  const new({super.key});

  @override
  State<PrintingPage> createState() => _PrintingPageState();
}

class _PrintingPageState extends State<PrintingPage> {
  PrintingTab _tab = PrintingTab.general;
  List<PrinterConfigData> _printers = [...mockPrinters];
  int _nextPrinterId = mockPrinters.length + 1;

  void _addPrinter(PrinterParams params) {
    setState(() {
      _printers = [
        ..._printers,
        PrinterConfigData(
          id: 'printer-${_nextPrinterId++}',
          name: params.name,
          deviceId: params.deviceId,
          paperWidthMm: params.paperWidthMm,
        ),
      ];
    });
  }

  void _updatePrinter(String id, PrinterParams params) {
    setState(() {
      _printers = [
        for (final printer in _printers)
          if (printer.id == id)
            printer.copyWith(name: params.name, deviceId: params.deviceId, paperWidthMm: params.paperWidthMm)
          else
            printer,
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return SettingsPageLayout(
      title: 'Impresión',
      description: 'Configura la impresión de recibos y comandas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TmTabs(
            items: const [
              TmNavigationItem(label: 'General'),
              TmNavigationItem(label: 'Recibo de venta'),
              TmNavigationItem(label: 'Comanda de cocina'),
            ],
            selectedIndex: _tab.index,
            onChanged: (index) => setState(() => _tab = PrintingTab.values[index]),
            scrollable: true,
          ),
          Divider(height: 1, color: colors.divider),
          const SizedBox(height: TmSpacing.md),
          Expanded(
            child: IndexedStack(
              index: _tab.index,
              children: [
                PrintersConfigView(printers: _printers, onCreatePrinter: _addPrinter, onUpdatePrinter: _updatePrinter),
                SalesReceiptConfigView(printers: _printers),
                KitchenOrderConfigView(printers: _printers),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

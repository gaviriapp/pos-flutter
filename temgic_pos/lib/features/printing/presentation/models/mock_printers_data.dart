import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';

/// Impresoras mock de la configuración.
const List<PrinterConfigData> mockPrinters = [
  PrinterConfigData(id: 'printer-1', name: 'Caja principal', deviceId: 'usb-02', paperWidthMm: 80),
  PrinterConfigData(id: 'printer-2', name: 'Cocina', deviceId: 'usb-01', paperWidthMm: 58),
];

import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/printing/presentation/forms/printers/forms.dart';
import 'package:temgic_pos/features/printing/presentation/models/mock_printer_devices_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_config_data.dart';
import 'package:temgic_pos/features/printing/presentation/models/printer_device_data.dart';
import 'package:temgic_pos/features/printing/presentation/widgets/shared/printing_choice_group.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Modal para agregar o editar una impresora.
class PrinterFormDialog extends StatefulWidget {
  /// Crea el modal.
  const new({required this.devices, this.printer, super.key});

  /// Dispositivos de impresión disponibles.
  final List<PrinterDeviceData> devices;

  /// Impresora a editar. Si es null, se crea una nueva.
  final PrinterConfigData? printer;

  /// Abre el modal y devuelve los params guardados.
  static Future<PrinterParams?> show(
    BuildContext context, {
    List<PrinterDeviceData> devices = mockPrinterDevices,
    PrinterConfigData? printer,
  }) {
    return TmDialog.showContent<PrinterParams>(
      context,
      maxWidth: 520,
      barrierDismissible: false,
      content: PrinterFormDialog(devices: devices, printer: printer),
    );
  }

  @override
  State<PrinterFormDialog> createState() => _PrinterFormDialogState();
}

class _PrinterFormDialogState extends State<PrinterFormDialog> {
  late final FormGroup _form;

  bool get _isEditing => widget.printer != null;

  List<TmSelectItem> get _deviceItems => [
    for (var index = 0; index < widget.devices.length; index++)
      TmSelectItem(id: index + 1, name: widget.devices[index].name),
  ];

  @override
  void initState() {
    super.initState();
    _form = PrinterFormController.build(devices: widget.devices, printer: widget.printer);
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _close() {
    Navigator.of(context, rootNavigator: true).pop();
  }

  void _save() {
    _form.markAllAsTouched();
    if (_form.invalid) {
      return;
    }

    final params = PrinterFormMapper.fromForm(_form, devices: widget.devices);
    if (params == null) {
      return;
    }

    Navigator.of(context, rootNavigator: true).pop(params);
  }

  void _testPrint() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Imprimir prueba: pendiente de implementar.')));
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
                  child: _PrinterDialogHeader(isEditing: _isEditing, onClose: _close),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: TmSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TmDropdown(
                          formControlName: PrinterFormController.deviceControl,
                          labelText: 'Impresora del equipo',
                          hint: 'Selecciona una impresora',
                          items: _deviceItems,
                          validationMessages: {
                            ValidationMessage.required: (_) => 'Selecciona una impresora del equipo.',
                          },
                        ),
                        const SizedBox(height: TmSpacing.md),
                        TmInput<String>(
                          formControlName: PrinterFormController.nameControl,
                          labelText: 'Nombre en el POS',
                          hintText: 'Ej. Barra',
                          helperText: 'Así aparecerá al elegir dónde imprimir.',
                          validationMessages: {ValidationMessage.required: (_) => 'Ingresa el nombre en el POS.'},
                        ),
                        const SizedBox(height: TmSpacing.md),
                        const _PrinterPaperWidthField(),
                        const SizedBox(height: TmSpacing.md),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TmButton(
                            label: 'Imprimir prueba',
                            variant: TmButtonVariant.outlined,
                            size: TmButtonSize.small,
                            prefixIcon: const Icon(Icons.print_outlined),
                            onPressed: _testPrint,
                          ),
                        ),
                        const SizedBox(height: TmSpacing.md),
                      ],
                    ),
                  ),
                ),
                Divider(height: 1, color: colors.divider),
                Padding(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.lg),
                  child: ReactiveFormConsumer(
                    builder: (context, form, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TmButton(label: 'Cancelar', variant: TmButtonVariant.outlined, onPressed: _close),
                          const SizedBox(width: TmSpacing.sm),
                          TmButton(
                            label: _isEditing ? 'Guardar cambios' : 'Agregar impresora',
                            onPressed: form.valid ? _save : null,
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

/// Cabecera del modal de impresora.
class _PrinterDialogHeader extends StatelessWidget {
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEditing ? 'Editar impresora' : 'Agregar impresora',
                style: tm.textTheme.headingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                isEditing ? 'Actualiza el equipo y el ancho de papel.' : 'Elige el equipo y configura el papel.',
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

/// Selector del ancho de papel.
class _PrinterPaperWidthField extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return ReactiveFormConsumer(
      builder: (context, form, child) {
        final selected = form.control(PrinterFormController.paperWidthControl).value as int?;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Ancho de papel', style: TmInputDecoration.labelStyle(context)),
            const SizedBox(height: TmInputDecoration.labelGap),
            PrintingChoiceGroup(
              items: [
                for (final width in PrinterFormController.paperWidthOptions)
                  PrintingChoiceItem(value: width, label: '$width mm'),
              ],
              selectedValue: selected,
              onChanged: (value) => form.control(PrinterFormController.paperWidthControl).value = value,
            ),
          ],
        );
      },
    );
  }
}

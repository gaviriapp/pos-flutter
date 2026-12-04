import 'package:flutter/material.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Formulario de apertura de caja: base inicial + confirmación.
///
/// El campo acepta solo dígitos (vacío equivale a `0`) y notifica el monto con
/// [onSubmit]. Si [onSubmit] es null, el botón "Abrir turno" queda deshabilitado.
class OpenCashRegisterForm extends StatefulWidget {
  /// Crea el [OpenCashRegisterForm].
  const new({super.key, this.initialBaseValue = 0, this.onSubmit});

  /// Valor inicial del campo. Si es `0` el campo queda vacío para mostrar el
  /// hint.
  final num initialBaseValue;

  /// Callback con el monto de la base al confirmar.
  final ValueChanged<num>? onSubmit;

  @override
  State<OpenCashRegisterForm> createState() => _OpenCashRegisterFormState();
}

class _OpenCashRegisterFormState extends State<OpenCashRegisterForm> {
  late final TextEditingController _baseController;

  @override
  void initState() {
    super.initState();
    _baseController = TextEditingController(text: _formatInitialValue(widget.initialBaseValue));
  }

  @override
  void dispose() {
    _baseController.dispose();
    super.dispose();
  }

  static String _formatInitialValue(num value) {
    if (value <= 0) {
      return '';
    }

    return value % 1 == 0 ? value.toInt().toString() : value.toString();
  }

  void _submit() {
    final text = _baseController.text.trim();
    widget.onSubmit?.call(text.isEmpty ? 0 : (num.tryParse(text) ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Base inicial:',
          style: tm.textTheme.subheadingLG.copyWith(fontWeight: FontWeight.bold, color: colors.primary),
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(
          'A continuación ingresará la base con la que arrancará el turno',
          style: tm.textTheme.bodyMedium.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: TmSpacing.lg),
        TmNumberInput(
          labelText: 'Ingrese el valor que quedará en la base',
          hintText: '0',
          helperText: 'El valor puede ser cero',
          controller: _baseController,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: TmSpacing.lg),
        TmButton(label: 'Abrir turno', width: double.infinity, onPressed: widget.onSubmit == null ? null : _submit),
      ],
    );
  }
}

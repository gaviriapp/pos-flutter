import 'package:flutter/material.dart';
import 'package:temgic_pos/features/cash_register/presentation/models/close_register_result.dart';
import 'package:temgic_pos/features/cash_register/presentation/models/close_register_summary.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/cash_difference_alert.dart';
import 'package:temgic_pos/features/cash_register/presentation/widgets/cash_summary.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Modal de cierre de caja.
///
/// Muestra el resumen del efectivo del turno, permite ingresar el dinero
/// contado y calcula la diferencia frente al efectivo esperado. No ejecuta
/// lógica de negocio: notifica el conteo y la observación con
/// [onConfirmClose].
///
/// ## Ejemplo:
/// ```dart
/// final result = await CloseRegisterDialog.show(
///   context,
///   shiftSummary: summary,
/// );
/// if (result != null) {
///   // procesar el cierre
/// }
/// ```
class CloseRegisterDialog extends StatefulWidget {
  /// Crea el [CloseRegisterDialog].
  const new({required this.shiftSummary, required this.onClose, required this.onConfirmClose, super.key});

  /// Datos del turno que se está cerrando.
  final CloseRegisterSummary shiftSummary;

  /// Callback para cerrar el modal sin confirmar.
  final VoidCallback onClose;

  /// Callback al confirmar el cierre con el efectivo contado y la observación.
  final void Function(int countedCash, String observation) onConfirmClose;

  /// Ancho máximo del modal.
  static const double dialogMaxWidth = 640;

  /// Abre el modal como diálogo y devuelve el resultado al confirmar.
  static Future<CloseRegisterResult?> show(
    BuildContext context, {
    required CloseRegisterSummary shiftSummary,
    bool barrierDismissible = false,
  }) {
    return TmDialog.showContent<CloseRegisterResult>(
      context,
      maxWidth: dialogMaxWidth,
      barrierDismissible: barrierDismissible,
      content: CloseRegisterDialog(
        shiftSummary: shiftSummary,
        onClose: () => Navigator.of(context, rootNavigator: true).pop(),
        onConfirmClose: (countedCash, observation) => Navigator.of(
          context,
          rootNavigator: true,
        ).pop(CloseRegisterResult(countedCash: countedCash, observation: observation)),
      ),
    );
  }

  @override
  State<CloseRegisterDialog> createState() => _CloseRegisterDialogState();
}

class _CloseRegisterDialogState extends State<CloseRegisterDialog> {
  final TextEditingController _countedCashController = TextEditingController();
  final TextEditingController _observationController = TextEditingController();
  int? _countedCash;

  @override
  void dispose() {
    _countedCashController.dispose();
    _observationController.dispose();
    super.dispose();
  }

  void _onCountedCashChanged(String value) {
    setState(() {
      _countedCash = int.tryParse(value);
    });
  }

  void _confirm() {
    final countedCash = _countedCash;
    if (countedCash == null) {
      return;
    }

    widget.onConfirmClose(countedCash, _observationController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final countedCash = _countedCash;

    return SizedBox(
      width: double.infinity,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
        child: ColoredBox(
          color: colors.background,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.lg, TmSpacing.lg, TmSpacing.md),
                child: _CloseRegisterHeader(summary: widget.shiftSummary, onClose: widget.onClose),
              ),
              Divider(height: 1, color: colors.divider),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.lg, TmSpacing.lg, TmSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CashSummary(summary: widget.shiftSummary),
                      const SizedBox(height: TmSpacing.lg),
                      Divider(height: 1, color: colors.divider),
                      const SizedBox(height: TmSpacing.lg),
                      _CountedCashSection(
                        controller: _countedCashController,
                        countedCash: countedCash,
                        expectedCash: widget.shiftSummary.expectedCash,
                        onChanged: _onCountedCashChanged,
                      ),
                      const SizedBox(height: TmSpacing.lg),
                      TmTextArea(
                        controller: _observationController,
                        labelText: 'Observación (opcional)',
                        hintText: 'Escribe una nota sobre el cierre',
                        maxLines: 4,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(TmSpacing.lg, TmSpacing.md, TmSpacing.lg, TmSpacing.lg),
                child: _CloseRegisterActions(
                  onCancel: widget.onClose,
                  onConfirm: countedCash == null ? null : _confirm,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Cabecera del modal con icono, título, datos del turno y cierre.
class _CloseRegisterHeader extends StatelessWidget {
  const new({required this.summary, required this.onClose});

  final CloseRegisterSummary summary;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _CloseRegisterIcon(),
        const SizedBox(width: TmSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Cerrar caja',
                style: tm.textTheme.headingXL.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text(
                '${summary.cashierName} · Turno abierto a las ${summary.openedAtLabel}',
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

/// Icono de la cabecera del modal.
class _CloseRegisterIcon extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return Container(
      width: TmSizes.controlLg,
      height: TmSizes.controlLg,
      decoration: BoxDecoration(color: colors.primarySubtle, borderRadius: BorderRadius.circular(TmRadius.lg)),
      child: Icon(Icons.shopping_bag_outlined, size: TmSizes.iconLg, color: colors.primary),
    );
  }
}

/// Sección para capturar el efectivo contado y mostrar la diferencia.
class _CountedCashSection extends StatelessWidget {
  const new({required this.controller, required this.countedCash, required this.expectedCash, required this.onChanged});

  final TextEditingController controller;
  final int? countedCash;
  final int expectedCash;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final difference = countedCash == null ? null : countedCash! - expectedCash;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '¿Cuánto efectivo hay en caja?',
          style: tm.textTheme.subheadingLG.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
        ),
        const SizedBox(height: TmSpacing.xxs),
        Text(
          'Ingresa el dinero que contraste físicamente.',
          style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
        ),
        const SizedBox(height: TmSpacing.md),
        TmNumberInput(
          controller: controller,
          autofocus: true,
          hintText: '0',
          prefixIcon: Icon(Icons.payments_outlined, size: TmSizes.iconMd, color: colors.iconSecondary),
          onChanged: onChanged,
        ),
        if (difference != null) ...[const SizedBox(height: TmSpacing.md), CashDifferenceAlert(difference: difference)],
      ],
    );
  }
}

/// Acciones inferiores del modal.
class _CloseRegisterActions extends StatelessWidget {
  const new({required this.onCancel, required this.onConfirm});

  final VoidCallback onCancel;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TmButton(label: 'Cancelar', variant: TmButtonVariant.outlined, onPressed: onCancel),
        ),
        const SizedBox(width: TmSpacing.md),
        Expanded(
          child: TmButton(label: 'Confirmar cierre', onPressed: onConfirm),
        ),
      ],
    );
  }
}

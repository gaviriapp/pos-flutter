import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/forms/fiscal_configuration/forms.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/fiscal_configuration/fiscal_card.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card con las preferencias de emisión.
class FiscalPreferencesCard extends StatelessWidget {
  /// Crea la card.
  const new({required this.taxProfileConfigured, super.key});

  /// Si el perfil fiscal del negocio está configurado.
  final bool taxProfileConfigured;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return FiscalCard(
      title: 'Preferencias de emisión',
      child: Column(
        children: [
          const _FiscalToggleRow(
            label: 'Enviar factura por correo automáticamente',
            description: 'Solo si el comprador proporcionó un correo.',
            controlName: FiscalConfigurationFormController.sendInvoiceByEmailControl,
          ),
          Divider(height: 1, color: colors.divider),
          _FiscalTaxProfileRow(configured: taxProfileConfigured),
        ],
      ),
    );
  }
}

class _FiscalToggleRow extends StatelessWidget {
  const new({required this.label, required this.description, required this.controlName});

  final String label;
  final String description;
  final String controlName;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label, style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary)),
                const SizedBox(height: TmSpacing.xxs),
                Text(description, style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
              ],
            ),
          ),
          const SizedBox(width: TmSpacing.md),
          TmSwitch(formControlName: controlName),
        ],
      ),
    );
  }
}

class _FiscalTaxProfileRow extends StatelessWidget {
  const new({required this.configured});

  final bool configured;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: TmSpacing.md, vertical: TmSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Perfil fiscal del negocio', style: tm.textTheme.bodySemiBold.copyWith(color: colors.textPrimary)),
                const SizedBox(height: TmSpacing.xxs),
                Text(
                  'Se aplica al emitir las facturas del negocio.',
                  style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: TmSpacing.md),
          TmBadge(
            label: configured ? 'Configurado' : 'Sin configurar',
            variant: configured ? TmBadgeVariant.success : TmBadgeVariant.warning,
            style: TmBadgeStyle.soft,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/summary/electronic_invoicing_summary_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/fiscal_configuration/fiscal_card.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/fiscal_configuration/fiscal_metric.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card con la conexión a Factus.
class FiscalConnectionCard extends StatelessWidget {
  /// Crea la card.
  const new({
    required this.businessName,
    required this.nit,
    required this.status,
    required this.environment,
    required this.lastVerifiedAt,
    required this.onVerify,
    super.key,
  });

  /// Razón social del negocio.
  final String businessName;

  /// NIT del negocio.
  final String nit;

  /// Estado de la conexión.
  final ElectronicInvoicingConnectionStatus status;

  /// Ambiente de emisión.
  final ElectronicInvoicingEnvironment environment;

  /// Fecha y hora de la última verificación.
  final DateTime lastVerifiedAt;

  /// Callback para verificar la conexión.
  final VoidCallback onVerify;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final isConnected = status == ElectronicInvoicingConnectionStatus.connected;
    final environmentLabel = switch (environment) {
      ElectronicInvoicingEnvironment.production => 'Producción',
      ElectronicInvoicingEnvironment.testing => 'Pruebas',
    };

    return FiscalCard(
      title: 'Conexión con Factus',
      badge: TmBadge(
        label: isConnected ? 'Conectado' : 'Sin conexión',
        variant: isConnected ? TmBadgeVariant.success : TmBadgeVariant.error,
        style: TmBadgeStyle.soft,
        showDot: true,
      ),
      action: TmButton(
        label: 'Verificar conexión',
        variant: TmButtonVariant.outlined,
        size: TmButtonSize.small,
        onPressed: onVerify,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(TmSpacing.md, TmSpacing.sm, TmSpacing.md, TmSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: FiscalMetric(label: 'Razón social', value: businessName),
                  ),
                  VerticalDivider(width: TmSpacing.lg, thickness: 1, color: colors.divider),
                  Expanded(
                    child: FiscalMetric(label: 'NIT', value: nit),
                  ),
                  VerticalDivider(width: TmSpacing.lg, thickness: 1, color: colors.divider),
                  Expanded(
                    child: FiscalMetric(label: 'Ambiente', value: environmentLabel),
                  ),
                ],
              ),
            ),
            const SizedBox(height: TmSpacing.sm),
            Text(
              'Última verificación: ${formatInvoicingTime(lastVerifiedAt)}',
              style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

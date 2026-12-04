import 'package:flutter/material.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/summary/electronic_invoicing_summary_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/utils/invoicing_formatters.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card con el estado de la conexión con Factus.
class InvoicingConnectionCard extends StatelessWidget {
  /// Crea el card.
  const new({
    required this.businessName,
    required this.status,
    required this.environment,
    required this.lastVerifiedAt,
    super.key,
  });

  /// Nombre del negocio.
  final String businessName;

  /// Estado de la conexión.
  final ElectronicInvoicingConnectionStatus status;

  /// Ambiente de emisión.
  final ElectronicInvoicingEnvironment environment;

  /// Fecha y hora de la última verificación.
  final DateTime lastVerifiedAt;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final isConnected = status == ElectronicInvoicingConnectionStatus.connected;
    final environmentLabel = switch (environment) {
      ElectronicInvoicingEnvironment.production => 'Producción',
      ElectronicInvoicingEnvironment.testing => 'Pruebas',
    };

    return ContentPanel(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Conexión con Factus',
                        style: tm.textTheme.subheadingSM.copyWith(
                          fontWeight: TmFontWeights.bold,
                          color: colors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: TmSpacing.xs),
                    TmBadge(
                      label: isConnected ? 'Conectado' : 'Sin conexión',
                      variant: isConnected ? TmBadgeVariant.success : TmBadgeVariant.error,
                      style: TmBadgeStyle.soft,
                      showDot: true,
                    ),
                  ],
                ),
                const SizedBox(height: TmSpacing.xxs),
                Text(
                  '$businessName · Última verificación: ${formatInvoicingTime(lastVerifiedAt)}',
                  style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: TmSpacing.md),
          TmTag(label: environmentLabel),
        ],
      ),
    );
  }
}

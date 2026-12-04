import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/summary/mock_electronic_invoicing_summary.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/pages/electronic_invoicing_documents_page.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/pages/electronic_invoicing_fiscal_configuration_page.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/summary/invoicing_attention_banner.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/summary/invoicing_connection_card.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/summary/invoicing_emission_card.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/summary/invoicing_numbering_card.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Resumen de facturación electrónica.
class ElectronicInvoicingSummaryPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'settingsElectronicInvoicingSummary';

  /// Creates the [ElectronicInvoicingSummaryPage].
  const new({super.key});

  @override
  State<ElectronicInvoicingSummaryPage> createState() => _ElectronicInvoicingSummaryPageState();
}

class _ElectronicInvoicingSummaryPageState extends State<ElectronicInvoicingSummaryPage> {
  late DateTime _lastVerifiedAt = mockElectronicInvoicingSummary.lastVerifiedAt;

  void _refreshStatus() {
    setState(() => _lastVerifiedAt = DateTime.now());
    _showMessage('Estado actualizado.');
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final summary = mockElectronicInvoicingSummary;

    return SettingsPageLayout(
      title: 'Facturación electrónica',
      description: 'Consulta el estado de emisión de tu negocio.',
      trailing: TmButton(
        label: 'Actualizar estado',
        variant: TmButtonVariant.outlined,
        prefixIcon: const Icon(Icons.refresh),
        onPressed: _refreshStatus,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InvoicingConnectionCard(
              businessName: summary.businessName,
              status: summary.connectionStatus,
              environment: summary.environment,
              lastVerifiedAt: _lastVerifiedAt,
            ),
            if (summary.errorToday > 0) ...[
              const SizedBox(height: TmSpacing.md),
              InvoicingAttentionBanner(
                errorCount: summary.errorToday,
                onViewDocuments: () => context.goNamed(ElectronicInvoicingDocumentsPage.routeName),
              ),
            ],
            const SizedBox(height: TmSpacing.md),
            InvoicingEmissionCard(
              validated: summary.validatedToday,
              pending: summary.pendingToday,
              error: summary.errorToday,
            ),
            const SizedBox(height: TmSpacing.md),
            InvoicingNumberingCard(
              prefix: summary.prefix,
              rangeValidUntil: summary.rangeValidUntil,
              remainingConsecutives: summary.remainingConsecutives,
              planName: summary.planName,
              planValidUntil: summary.planValidUntil,
              availableDocuments: summary.availableDocuments,
              onReviewNumbering: () => context.goNamed(ElectronicInvoicingFiscalConfigurationPage.routeName),
            ),
            const SizedBox(height: TmSpacing.lg),
          ],
        ),
      ),
    );
  }
}

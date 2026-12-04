import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/forms/fiscal_configuration/forms.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/fiscal_configuration/fiscal_configuration_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/models/fiscal_configuration/mock_fiscal_configuration_data.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/fiscal_configuration/fiscal_configuration_actions.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/fiscal_configuration/fiscal_connection_card.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/fiscal_configuration/fiscal_numbering_card.dart';
import 'package:temgic_pos/features/electronic_invoicing/presentation/widgets/fiscal_configuration/fiscal_preferences_card.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Configuración fiscal de facturación electrónica.
class ElectronicInvoicingFiscalConfigurationPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'settingsElectronicInvoicingFiscalConfiguration';

  /// Creates the [ElectronicInvoicingFiscalConfigurationPage].
  const new({super.key});

  @override
  State<ElectronicInvoicingFiscalConfigurationPage> createState() => _ElectronicInvoicingFiscalConfigurationPageState();
}

class _ElectronicInvoicingFiscalConfigurationPageState extends State<ElectronicInvoicingFiscalConfigurationPage> {
  late final FiscalConfigurationData _configuration;
  late final FormGroup _form;
  late DateTime _lastVerifiedAt;
  late String _savedRangeId;
  late bool _savedSendInvoiceByEmail;

  @override
  void initState() {
    super.initState();
    _configuration = mockFiscalConfiguration;
    _form = FiscalConfigurationFormController.build(data: _configuration);
    _lastVerifiedAt = _configuration.lastVerifiedAt;
    _savedRangeId = _configuration.ranges.isEmpty ? '' : _configuration.ranges.first.id;
    _savedSendInvoiceByEmail = _configuration.sendInvoiceByEmail;
  }

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _verifyConnection() {
    setState(() => _lastVerifiedAt = DateTime.now());
    _showMessage('Conexión verificada.');
  }

  void _syncRanges() {
    _showMessage('Rangos sincronizados.');
  }

  void _discard() {
    _form.reset(
      value: {
        FiscalConfigurationFormController.rangeControl: FiscalConfigurationFormController.rangeOptionId(
          _configuration.ranges,
          _savedRangeId,
        ),
        FiscalConfigurationFormController.sendInvoiceByEmailControl: _savedSendInvoiceByEmail,
      },
    );
    _showMessage('Cambios descartados.');
  }

  void _save() {
    _form.markAllAsTouched();
    if (_form.invalid) {
      return;
    }

    final params = FiscalConfigurationFormMapper.fromForm(_form, ranges: _configuration.ranges);
    if (params == null) {
      return;
    }

    _savedRangeId = params.rangeId;
    _savedSendInvoiceByEmail = params.sendInvoiceByEmail;
    _showMessage('Configuración fiscal guardada.');
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return SettingsPageLayout(
      title: 'Configuración fiscal',
      description: 'Administra la conexión, la numeración y las preferencias de emisión.',
      child: ReactiveForm(
        formGroup: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FiscalConnectionCard(
                      businessName: _configuration.businessName,
                      nit: _configuration.nit,
                      status: _configuration.connectionStatus,
                      environment: _configuration.environment,
                      lastVerifiedAt: _lastVerifiedAt,
                      onVerify: _verifyConnection,
                    ),
                    const SizedBox(height: TmSpacing.md),
                    FiscalNumberingCard(ranges: _configuration.ranges, onSynchronize: _syncRanges),
                    const SizedBox(height: TmSpacing.md),
                    FiscalPreferencesCard(taxProfileConfigured: _configuration.taxProfileConfigured),
                    const SizedBox(height: TmSpacing.lg),
                  ],
                ),
              ),
            ),
            FiscalConfigurationActions(onDiscard: _discard, onSave: _save),
          ],
        ),
      ),
    );
  }
}

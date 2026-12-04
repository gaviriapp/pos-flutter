import 'package:flutter/material.dart';
import 'package:temgic_pos/features/business/presentation/models/mock_business_info_data.dart';
import 'package:temgic_pos/features/business/presentation/widgets/business_info_form.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';

/// Datos del negocio.
class BusinessInfoPage extends StatelessWidget {
  /// Route name for this page.
  static const routeName = 'settingsBusinessInfo';

  /// Creates the [BusinessInfoPage].
  const new({super.key});

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return SettingsPageLayout(
      title: 'Datos del negocio',
      description: 'Administra la información comercial y de contacto de tu restaurante.',
      supportingText: 'Estos datos aparecerán en tus comprobantes y en la información de contacto del negocio.',
      child: SingleChildScrollView(
        child: BusinessInfoForm(
          business: mockBusinessInfo,
          cities: mockBusinessCities,
          onDiscardChanges: () => _showMessage(context, 'Cambios descartados.'),
          onSaveBusinessData: (_) => _showMessage(context, 'Datos del negocio guardados.'),
        ),
      ),
    );
  }
}

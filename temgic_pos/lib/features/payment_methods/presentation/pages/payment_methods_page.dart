import 'package:flutter/material.dart';
import 'package:temgic_pos/features/payment_methods/presentation/models/mock_payment_methods_data.dart';
import 'package:temgic_pos/features/payment_methods/presentation/models/payment_method_config_data.dart';
import 'package:temgic_pos/features/payment_methods/presentation/widgets/payment_method_toggle_tile.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Métodos de pago.
class PaymentMethodsPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'settingsPaymentMethods';

  /// Creates the [PaymentMethodsPage].
  const new({super.key});

  @override
  State<PaymentMethodsPage> createState() => _PaymentMethodsPageState();
}

class _PaymentMethodsPageState extends State<PaymentMethodsPage> {
  final List<PaymentMethodConfigData> _methods = [...mockPaymentMethods];

  void _setStatus(String id, bool isActive) {
    setState(() {
      final index = _methods.indexWhere((method) => method.id == id);
      if (index < 0) {
        return;
      }
      _methods[index] = _methods[index].copyWith(isActive: isActive);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SettingsPageLayout(
      title: 'Métodos de pago',
      description: 'Configura las opciones disponibles al cobrar.',
      child: SingleChildScrollView(
        child: ContentPanel(
          padding: EdgeInsets.zero,
          child: _methods.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(TmSpacing.xl),
                  child: TmEmptyState(
                    icon: Icons.credit_card_outlined,
                    title: 'Sin métodos de pago',
                    description: 'Aún no hay métodos de pago configurados.',
                  ),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var index = 0; index < _methods.length; index++)
                      PaymentMethodToggleTile(
                        method: _methods[index],
                        showDivider: index < _methods.length - 1,
                        onChanged: (isActive) => _setStatus(_methods[index].id, isActive),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}

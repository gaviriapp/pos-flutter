import 'package:flutter/material.dart';
import 'package:temgic_pos/features/order_types/presentation/widgets/order_types_config_view.dart';
import 'package:temgic_pos/features/sales/presentation/widgets/additional_fees_config_view.dart';
import 'package:temgic_pos/features/tables/presentation/widgets/tables_config_view.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Pestañas de configuración de operación del POS.
enum PosOperationTab { tables, orderTypes, additionalCharges }

/// Operación del POS.
class PosOperationPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'settingsPosOperation';

  /// Creates the [PosOperationPage].
  const new({super.key});

  @override
  State<PosOperationPage> createState() => _PosOperationPageState();
}

class _PosOperationPageState extends State<PosOperationPage> {
  PosOperationTab _tab = PosOperationTab.tables;

  @override
  Widget build(BuildContext context) {
    return SettingsPageLayout(
      title: 'Operación del POS',
      description: 'Configura cómo se toman los pedidos en tu restaurante.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TmTabs(
            items: const [
              TmNavigationItem(label: 'Mesas'),
              TmNavigationItem(label: 'Tipos de pedido'),
              TmNavigationItem(label: 'Cobros adicionales'),
            ],
            selectedIndex: _tab.index,
            onChanged: (index) => setState(() => _tab = PosOperationTab.values[index]),
            scrollable: true,
          ),
          const SizedBox(height: TmSpacing.lg),
          Expanded(
            child: IndexedStack(
              index: _tab.index,
              children: const [TablesConfigView(), OrderTypesConfigView(), AdditionalFeesConfigView()],
            ),
          ),
        ],
      ),
    );
  }
}

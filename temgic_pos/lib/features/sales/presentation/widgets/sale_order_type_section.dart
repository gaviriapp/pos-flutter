import 'package:flutter/material.dart';
import 'package:temgic_pos/app/theme/app_theme.dart';
import 'package:temgic_pos/features/sales/data/mock_sales_tables.dart';
import 'package:temgic_pos/features/sales/presentation/models/sale_order_draft.dart';
import 'package:temgic_pos/features/sales/presentation/models/sales_order_type.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Selector del tipo de pedido y sus campos adicionales.
///
/// Muestra el dropdown de mesas para consumo en el local y el input de
/// dirección para domicilio. Para llevar no agrega campos.
class SaleOrderTypeSection extends StatelessWidget {
  /// Crea el [SaleOrderTypeSection].
  const new({
    required this.draft,
    required this.tableLocked,
    required this.addressController,
    required this.onTypeChanged,
    required this.onTableChanged,
    required this.onAddressChanged,
    super.key,
  });

  /// Datos actuales del pedido.
  final SaleOrderDraft draft;

  /// Si el tipo de pedido y la mesa vienen bloqueados desde Mesas.
  final bool tableLocked;

  /// Controlador del campo de dirección.
  final TextEditingController addressController;

  /// Callback al cambiar el tipo de pedido.
  final ValueChanged<SalesOrderType> onTypeChanged;

  /// Callback al seleccionar una mesa.
  final ValueChanged<int?> onTableChanged;

  /// Callback al cambiar la dirección.
  final ValueChanged<String> onAddressChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        TmSegmentedControl(
          bordered: false,
          enabled: !tableLocked,
          backgroundColor: AppTheme.segmentedBackground,
          title: '¿Para dónde es el pedido?',
          expanded: true,
          items: [for (final type in SalesOrderType.values) TmSelectItem(id: type.id, name: type.label)],
          value: draft.type.id,
          onChanged: (id) {
            final type = SalesOrderType.fromId(id);
            if (type != null) {
              onTypeChanged(type);
            }
          },
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 180),
          alignment: Alignment.topCenter,
          child: switch (draft.type) {
            SalesOrderType.dineIn => Padding(
              padding: const EdgeInsets.only(top: TmSpacing.md),
              child: _TableDropdown(value: draft.tableNumber, enabled: !tableLocked, onChanged: onTableChanged),
            ),
            SalesOrderType.delivery => Padding(
              padding: const EdgeInsets.only(top: TmSpacing.md),
              child: _AddressInput(controller: addressController, onChanged: onAddressChanged),
            ),
            SalesOrderType.takeaway => const SizedBox.shrink(),
          },
        ),
      ],
    );
  }
}

/// Dropdown de mesas para el pedido en el local.
class _TableDropdown extends StatelessWidget {
  const new({required this.value, required this.enabled, required this.onChanged});

  final int? value;
  final bool enabled;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return TmDropdown(
      labelText: 'Mesa',
      hint: 'Selecciona una mesa',
      helperText: enabled ? null : 'Mesa asignada desde Mesas',
      enabled: enabled,
      items: [
        for (final table in mockSalesTables)
          TmSelectItem(id: table.number, name: 'Mesa ${table.number}', enabled: table.enabled || table.number == value),
      ],
      value: value,
      onChanged: onChanged,
    );
  }
}

/// Input de dirección para el pedido a domicilio.
class _AddressInput extends StatelessWidget {
  const new({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = TmTheme.of(context).colors;

    return TmInput<String>(
      controller: controller,
      labelText: 'Dirección de entrega',
      hintText: 'Ingresa la dirección',
      prefixIcon: Icon(Icons.location_on_outlined, size: TmSizes.iconMd, color: colors.iconSecondary),
      onChanged: onChanged,
    );
  }
}

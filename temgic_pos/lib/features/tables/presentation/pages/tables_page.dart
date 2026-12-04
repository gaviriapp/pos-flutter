import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:temgic_pos/features/sales/presentation/pages/sales_page.dart';
import 'package:temgic_pos/features/tables/data/mock_tables.dart';
import 'package:temgic_pos/features/tables/presentation/widgets/table_card.dart';
import 'package:temgic_pos/shared/models/sale_entry_data.dart';
import 'package:temgic_pos/shared/widgets/pos_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Tables section (Mesas): grid de mesas (solo UI, datos mock).
class TablesPage extends StatelessWidget {
  /// Route name for this page.
  static const routeName = 'tables';

  /// Creates the [TablesPage].
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return PosPageLayout(
      main: SingleChildScrollView(
        child: Wrap(
          spacing: TmSpacing.xl,
          runSpacing: TmSpacing.md,
          children: [
            for (final table in mockTables)
              TableCard(
                table: table,
                onTap: () => context.goNamed(
                  SalesPage.routeName,
                  extra: SaleEntryData(tableNumber: table.number, quantities: table.quantities),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

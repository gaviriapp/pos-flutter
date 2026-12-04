import 'package:flutter/material.dart';
import 'package:temgic_pos/features/tables/presentation/models/mock_table_configs.dart';
import 'package:temgic_pos/features/tables/presentation/models/table_config_data.dart';
import 'package:temgic_pos/features/tables/presentation/widgets/tables_config_filters.dart';
import 'package:temgic_pos/features/tables/presentation/widgets/tables_config_footer.dart';
import 'package:temgic_pos/features/tables/presentation/widgets/tables_config_table.dart';
import 'package:temgic_pos/shared/widgets/content_panel.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Vista de configuración de mesas.
class TablesConfigView extends StatefulWidget {
  /// Crea la vista.
  const new({super.key});

  @override
  State<TablesConfigView> createState() => _TablesConfigViewState();
}

class _TablesConfigViewState extends State<TablesConfigView> {
  static const int _defaultPageSize = 10;

  final List<TableConfigData> _tables = [...mockTableConfigs];
  String _query = '';
  int _statusFilterId = 0;
  int _page = 1;
  int _pageSize = _defaultPageSize;

  List<TableConfigData> get _filteredTables {
    final query = _query.trim().toLowerCase();
    return _tables.where((table) {
      final matchesQuery = query.isEmpty || table.name.toLowerCase().contains(query);
      final matchesStatus = switch (_statusFilterId) {
        1 => table.status == TableConfigStatus.active,
        2 => table.status == TableConfigStatus.inactive,
        _ => true,
      };
      return matchesQuery && matchesStatus;
    }).toList();
  }

  void _onQueryChanged(String query) {
    setState(() {
      _query = query;
      _page = 1;
    });
  }

  void _onStatusChanged(int? id) {
    setState(() {
      _statusFilterId = id ?? 0;
      _page = 1;
    });
  }

  void _onPageSizeChanged(int? pageSize) {
    if (pageSize == null) {
      return;
    }
    setState(() {
      _pageSize = pageSize;
      _page = 1;
    });
  }

  void _deleteTable(TableConfigData table) {
    setState(() {
      _tables.removeWhere((item) => item.id == table.id);
      final total = _filteredTables.length;
      final totalPages = total == 0 ? 1 : ((total + _pageSize - 1) ~/ _pageSize);
      if (_page > totalPages) {
        _page = totalPages;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${table.name} eliminada.')));
  }

  void _showPendingAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$action: pendiente de implementar.')));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredTables;
    final totalPages = filtered.isEmpty ? 1 : ((filtered.length + _pageSize - 1) ~/ _pageSize);
    final currentPage = _page < 1 ? 1 : (_page > totalPages ? totalPages : _page);
    final start = (currentPage - 1) * _pageSize;
    final pageTables = filtered.skip(start).take(_pageSize).toList();
    final activeCount = filtered.where((table) => table.isActive).length;

    return ContentPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _TablesConfigHeader(
            total: filtered.length,
            active: activeCount,
            onCreateMultiple: () => _showPendingAction('Crear varias'),
            onAddTable: () => _showPendingAction('Agregar mesa'),
          ),
          const SizedBox(height: TmSpacing.md),
          TablesConfigFilters(
            statusFilterId: _statusFilterId,
            onQueryChanged: _onQueryChanged,
            onStatusChanged: _onStatusChanged,
          ),
          const SizedBox(height: TmSpacing.md),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: TmEmptyState(
                      icon: Icons.table_rows_outlined,
                      title: 'Sin mesas',
                      description: 'No se encontraron mesas con los filtros actuales.',
                    ),
                  )
                : SingleChildScrollView(
                    child: TablesConfigTable(tables: pageTables, onDelete: _deleteTable),
                  ),
          ),
          const SizedBox(height: TmSpacing.md),
          TablesConfigFooter(
            from: filtered.isEmpty ? 0 : start + 1,
            to: filtered.isEmpty ? 0 : start + pageTables.length,
            total: filtered.length,
            page: currentPage,
            totalPages: totalPages,
            pageSize: _pageSize,
            onPageChanged: (page) => setState(() => _page = page),
            onPageSizeChanged: _onPageSizeChanged,
          ),
        ],
      ),
    );
  }
}

class _TablesConfigHeader extends StatelessWidget {
  const new({required this.total, required this.active, required this.onCreateMultiple, required this.onAddTable});

  final int total;
  final int active;
  final VoidCallback onCreateMultiple;
  final VoidCallback onAddTable;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final tablesLabel = total == 1 ? '1 mesa' : '$total mesas';
    final activeLabel = active == 1 ? '1 activa' : '$active activas';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Mesas',
                style: tm.textTheme.subheadingSM.copyWith(fontWeight: TmFontWeights.bold, color: colors.textPrimary),
              ),
              const SizedBox(height: TmSpacing.xxs),
              Text('$tablesLabel · $activeLabel', style: tm.textTheme.bodySM.copyWith(color: colors.textSecondary)),
            ],
          ),
        ),
        const SizedBox(width: TmSpacing.md),
        Wrap(
          spacing: TmSpacing.sm,
          runSpacing: TmSpacing.sm,
          children: [
            TmButton(label: 'Crear varias', variant: TmButtonVariant.outlined, onPressed: onCreateMultiple),
            TmButton(label: 'Agregar mesa', prefixIcon: const Icon(Icons.add), onPressed: onAddTable),
          ],
        ),
      ],
    );
  }
}

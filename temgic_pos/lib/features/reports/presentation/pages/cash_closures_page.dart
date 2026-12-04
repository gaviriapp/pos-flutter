import 'dart:async';

import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/cash_closures/cash_closure_models.dart';
import 'package:temgic_pos/features/reports/presentation/models/cash_closures/mock_cash_closures_data.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/cash_closures/cash_closure_detail_panel.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/cash_closures/cash_closure_movements_dialog.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/cash_closures/cash_closures_filters.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/cash_closures/cash_closures_metrics.dart';
import 'package:temgic_pos/features/reports/presentation/widgets/cash_closures/cash_closures_table.dart';
import 'package:temgic_pos/shared/widgets/settings_page_layout.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Cierres de caja.
class CashClosuresPage extends StatefulWidget {
  /// Route name for this page.
  static const routeName = 'cashClosures';

  /// Creates the [CashClosuresPage].
  const new({super.key});

  @override
  State<CashClosuresPage> createState() => _CashClosuresPageState();
}

class _CashClosuresPageState extends State<CashClosuresPage> {
  static const int _defaultPageSize = 10;

  final List<CashClosureData> _closures = [...mockCashClosures];
  CashClosureData? _selectedClosure = mockCashClosures.first;
  DateTimeRange _dateRange = DateTimeRange(start: DateTime(2026, 10, 23), end: DateTime(2026, 10, 29));
  String _query = '';
  int _responsibleFilterId = 0;
  int _resultFilterId = 0;
  int _searchResetToken = 0;
  int _page = 1;
  int _pageSize = _defaultPageSize;

  List<CashClosureData> get _filteredClosures {
    final query = _query.trim().toLowerCase();
    final responsible = _responsibleFilterId == 0 ? null : mockCashClosureResponsibles[_responsibleFilterId - 1];

    return _closures.where((closure) {
      final matchesQuery = query.isEmpty || closure.number.toLowerCase().contains(query);
      final matchesResponsible = responsible == null || closure.responsible == responsible;
      final matchesResult = switch (_resultFilterId) {
        1 => closure.differenceType == CashClosureDifferenceType.exact,
        2 => closure.differenceType == CashClosureDifferenceType.short,
        3 => closure.differenceType == CashClosureDifferenceType.over,
        _ => true,
      };
      return matchesQuery && matchesResponsible && matchesResult;
    }).toList();
  }

  CashClosuresSummaryData get _summary {
    final filtered = _filteredClosures;
    return CashClosuresSummaryData(
      count: filtered.length,
      withDifference: filtered.where((closure) => closure.differenceType != CashClosureDifferenceType.exact).length,
    );
  }

  void _onQueryChanged(String query) {
    setState(() {
      _query = query;
      _page = 1;
    });
  }

  void _onResponsibleChanged(int? id) {
    setState(() {
      _responsibleFilterId = id ?? 0;
      _page = 1;
    });
  }

  void _onResultChanged(int? id) {
    setState(() {
      _resultFilterId = id ?? 0;
      _page = 1;
    });
  }

  void _clearFilters() {
    setState(() {
      _query = '';
      _responsibleFilterId = 0;
      _resultFilterId = 0;
      _page = 1;
      _searchResetToken++;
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

  void _selectClosure(CashClosureData closure) {
    setState(() => _selectedClosure = closure);
  }

  void _closePanel() {
    setState(() => _selectedClosure = null);
  }

  void _openMovements(CashClosureDetailData detail) {
    unawaited(CashClosureMovementsDialog.show(context, detail: detail));
  }

  void _showPendingAction(String action) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$action: pendiente de implementar.')));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredClosures;
    final totalPages = filtered.isEmpty ? 1 : ((filtered.length + _pageSize - 1) ~/ _pageSize);
    final currentPage = _page < 1 ? 1 : (_page > totalPages ? totalPages : _page);
    final start = (currentPage - 1) * _pageSize;
    final pageClosures = filtered.skip(start).take(_pageSize).toList();
    final selectedDetail = _selectedClosure == null ? null : buildCashClosureDetail(_selectedClosure!);

    return SettingsPageLayout(
      title: 'Cierres de caja',
      description: 'Revisa el efectivo y las ventas de cada turno.',
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 300,
            child: TmDateRangePicker(
              value: _dateRange,
              onChanged: (range) {
                if (range != null) {
                  setState(() => _dateRange = range);
                }
              },
              hint: 'Selecciona un rango',
            ),
          ),
          const SizedBox(width: TmSpacing.md),
          TmButton(
            label: 'Exportar',
            prefixIcon: const Icon(Icons.download_outlined),
            onPressed: () => _showPendingAction('Exportar'),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CashClosuresFilters(
            searchResetToken: _searchResetToken,
            responsibleFilterId: _responsibleFilterId,
            resultFilterId: _resultFilterId,
            responsibles: mockCashClosureResponsibles,
            onQueryChanged: _onQueryChanged,
            onResponsibleChanged: _onResponsibleChanged,
            onResultChanged: _onResultChanged,
            onClear: _clearFilters,
          ),
          const SizedBox(height: TmSpacing.md),
          CashClosuresMetrics(summary: _summary),
          const SizedBox(height: TmSpacing.md),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: CashClosuresTable(
                    closures: pageClosures,
                    selectedClosure: _selectedClosure,
                    onSelectClosure: _selectClosure,
                    totalCount: filtered.length,
                    page: currentPage,
                    totalPages: totalPages,
                    pageSize: _pageSize,
                    onPageChanged: (page) => setState(() => _page = page),
                    onPageSizeChanged: _onPageSizeChanged,
                  ),
                ),
                if (selectedDetail != null) ...[
                  const SizedBox(width: TmSpacing.md),
                  SizedBox(
                    width: 400,
                    child: CashClosureDetailPanel(
                      detail: selectedDetail,
                      onClose: _closePanel,
                      onOpenMovements: () => _openMovements(selectedDetail),
                      onViewSales: () => _showPendingAction('Ver ventas'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

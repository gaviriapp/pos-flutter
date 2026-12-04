import 'package:flutter/material.dart';
import 'package:temgic_core/temgic_core.dart';
import 'package:temgic_pos/features/tables/data/mock_tables.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Card de una mesa (sección Mesas).
///
/// La imagen ya viene con color según el estado (libre u ocupada). El número de
/// la mesa se muestra centrado sobre la imagen y, en mesas ocupadas, debajo
/// aparece el consumo acumulado.
class TableCard extends StatelessWidget {
  /// Crea el [TableCard].
  const new({required this.table, this.onTap, this.width = 160, super.key});

  /// Mesa a mostrar.
  final MockTable table;

  /// Callback al presionar la mesa.
  final VoidCallback? onTap;

  /// Ancho de la card.
  final double width;

  bool get _occupied => table.status == TableStatus.occupied;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(TmRadius.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _TableImage(table: table, occupied: _occupied),
              const SizedBox(height: TmSpacing.xs),
              _TableStatusLabel(occupied: _occupied),
              if (_occupied) ...[
                const SizedBox(height: TmSpacing.xxs),
                _TableConsumption(consumption: table.consumption),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Imagen de la mesa con el número centrado encima.
class _TableImage extends StatelessWidget {
  const new({required this.table, required this.occupied});

  final MockTable table;
  final bool occupied;

  static const String _freeAsset = 'assets/images/table_free.png';
  static const String _occupiedAsset = 'assets/images/table_occupied.png';

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return AspectRatio(
      aspectRatio: 1586 / 992,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(occupied ? _occupiedAsset : _freeAsset, fit: BoxFit.contain),
          Center(
            child: Text(
              '${table.number}',
              style: tm.textTheme.headingLG.copyWith(color: occupied ? colors.primary : colors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

/// Estado de la mesa: punto de color + etiqueta centrada.
class _TableStatusLabel extends StatelessWidget {
  const new({required this.occupied});

  final bool occupied;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);
    final colors = tm.colors;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: TmSpacing.xs,
          height: TmSpacing.xs,
          decoration: BoxDecoration(color: occupied ? colors.primary : colors.success, shape: BoxShape.circle),
        ),
        const SizedBox(width: TmSpacing.xxs),
        Text(
          occupied ? 'Ocupada' : 'Libre',
          style: tm.textTheme.bodySMMedium.copyWith(color: occupied ? colors.primary : colors.textSecondary),
        ),
      ],
    );
  }
}

/// Consumo acumulado de la mesa.
class _TableConsumption extends StatelessWidget {
  const new({required this.consumption});

  final int consumption;

  @override
  Widget build(BuildContext context) {
    final tm = TmTheme.of(context);

    return Text(consumption.toCurrency(), style: tm.textTheme.bodySemiBold.copyWith(color: tm.colors.primary));
  }
}

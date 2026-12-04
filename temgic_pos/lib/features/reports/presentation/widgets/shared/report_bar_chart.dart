import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:temgic_pos/features/reports/presentation/models/shared/report_bar_point.dart';
import 'package:temgic_ui/temgic_ui.dart';

/// Gráfica de barras reutilizable para los reportes.
class ReportBarChart extends StatelessWidget {
  /// Crea la gráfica.
  const new({
    required this.data,
    required this.yAxisFormatter,
    this.height = 240,
    this.barColor,
    this.maxY,
    this.yInterval,
    super.key,
  });

  /// Puntos a graficar.
  final List<ReportBarPoint> data;

  /// Formatea los valores del eje Y.
  final String Function(double value) yAxisFormatter;

  /// Altura del área de la gráfica.
  final double height;

  /// Color de las barras. Por defecto, el primario del tema.
  final Color? barColor;

  /// Máximo del eje Y. Si es null, se calcula.
  final double? maxY;

  /// Intervalo del eje Y. Si es null, se calcula.
  final double? yInterval;

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return SizedBox(height: height);
    }

    final tm = TmTheme.of(context);
    final colors = tm.colors;
    final interval = yInterval ?? _niceInterval(data);
    final top = maxY ?? _niceMax(data, interval);
    final bottomInterval = _bottomInterval(data.length);
    final barWidth = _barWidth(data.length);

    return SizedBox(
      height: height,
      child: BarChart(
        BarChartData(
          minY: 0,
          maxY: top,
          alignment: BarChartAlignment.spaceAround,
          barGroups: [
            for (var index = 0; index < data.length; index++)
              BarChartGroupData(
                x: index,
                barRods: [
                  BarChartRodData(
                    toY: data[index].value,
                    color: barColor ?? colors.primary,
                    width: barWidth,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(TmRadius.sm)),
                  ),
                ],
              ),
          ],
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 72,
                interval: interval,
                getTitlesWidget: (value, meta) {
                  return SideTitleWidget(
                    meta: meta,
                    child: Text(
                      yAxisFormatter(value),
                      textAlign: TextAlign.right,
                      style: tm.textTheme.label.copyWith(color: colors.textSecondary),
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 42,
                interval: bottomInterval,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= data.length) {
                    return const SizedBox.shrink();
                  }
                  return SideTitleWidget(
                    meta: meta,
                    space: TmSpacing.xxs,
                    child: Text(
                      data[index].label,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tm.textTheme.label.copyWith(color: colors.textSecondary),
                    ),
                  );
                },
              ),
            ),
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
          ),
          gridData: FlGridData(
            horizontalInterval: interval,
            getDrawingHorizontalLine: (value) => FlLine(color: colors.borderSubtle, strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (group) => colors.primary,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final point = data[groupIndex];
                return BarTooltipItem(
                  point.tooltip ?? '${point.label}: ${yAxisFormatter(point.value)}',
                  tm.textTheme.label.copyWith(
                    color: colors.onPrimary,
                    fontWeight: TmFontWeights.semiBold,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  double _bottomInterval(int count) {
    if (count <= 7) {
      return 1;
    }
    return (count / 7).ceilToDouble();
  }

  double _barWidth(int count) {
    if (count <= 7) {
      return 28;
    }
    if (count <= 15) {
      return 20;
    }
    return 12;
  }

  double _niceInterval(List<ReportBarPoint> points) {
    final maxValue = points.map((point) => point.value).reduce((a, b) => a > b ? a : b);
    if (maxValue <= 0) {
      return 1;
    }

    final rough = maxValue / 4;
    final magnitude = math.pow(10, (math.log(rough) / math.log(10)).floor()).toDouble();
    final normalized = rough / magnitude;
    final niceNormalized = normalized <= 1
        ? 1.0
        : normalized <= 2
        ? 2.0
        : normalized <= 5
        ? 5.0
        : 10.0;
    return niceNormalized * magnitude;
  }

  double _niceMax(List<ReportBarPoint> points, double interval) {
    final maxValue = points.map((point) => point.value).reduce((a, b) => a > b ? a : b);
    if (maxValue <= 0) {
      return interval;
    }
    return (maxValue / interval).ceil() * interval;
  }
}

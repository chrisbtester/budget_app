import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/currency_formatter.dart';

class PayoffTimelineChart extends StatelessWidget {
  /// Total balance per month, index 0 = today.
  final List<int> balances;
  const PayoffTimelineChart({super.key, required this.balances});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Downsample long timelines so the chart stays responsive.
    final step = (balances.length / 240).ceil().clamp(1, 1000);
    final spots = <FlSpot>[
      for (var i = 0; i < balances.length; i += step)
        FlSpot(i.toDouble(), balances[i] / 100),
      if ((balances.length - 1) % step != 0)
        FlSpot((balances.length - 1).toDouble(), balances.last / 100),
    ];
    return SizedBox(
      height: 240,
      child: LineChart(LineChartData(
        minY: 0,
        gridData: const FlGridData(drawVerticalLine: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 56,
              getTitlesWidget: (v, m) => Text(
                  formatCents((v * 100).round(), whole: true),
                  style: Theme.of(context).textTheme.labelSmall),
            ),
          ),
          bottomTitles: AxisTitles(
            axisNameWidget: const Text('Months'),
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (v, m) => Text(v.toInt().toString(),
                  style: Theme.of(context).textTheme.labelSmall),
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: false,
            color: scheme.primary,
            barWidth: 3,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
                show: true, color: scheme.primary.withValues(alpha: 0.15)),
          ),
        ],
      )),
    );
  }
}

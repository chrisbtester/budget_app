import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/widgets/responsive_scaffold.dart';
import '../../../shared/widgets/summary_card.dart';
import '../../budget/providers/budget_providers.dart';
import '../../debt/providers/debt_providers.dart';
import '../../goals/providers/goals_providers.dart';
import '../providers/dashboard_providers.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(dashboardSummaryProvider);
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: [
        const MonthHeader(title: 'Dashboard'),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (s != null) _Kpis(summary: s),
            const SizedBox(height: 16),
            const _SpendingChart(),
            const SizedBox(height: 16),
            const _Snapshots(),
          ]),
        ),
      ],
    );
  }
}

class _Kpis extends StatelessWidget {
  final DashboardSummary summary;
  const _Kpis({required this.summary});

  @override
  Widget build(BuildContext context) {
    final negative = summary.remainingCents < 0;
    final cards = [
      SummaryCard(
          label: 'Monthly income',
          value: formatCents(summary.incomeCents),
          icon: Icons.south_west),
      SummaryCard(
          label: 'Total spent',
          value: formatCents(summary.spentCents),
          icon: Icons.north_east),
      SummaryCard(
          label: 'Remaining unallocated',
          value: formatCents(summary.remainingCents),
          valueColor: negative ? Colors.red : Colors.green.shade600,
          icon: Icons.account_balance_wallet_outlined),
    ];
    return LayoutBuilder(builder: (context, c) {
      final cols = c.maxWidth >= 700 ? 3 : 1;
      final w = (c.maxWidth - (cols - 1) * 12) / cols;
      return Wrap(spacing: 12, runSpacing: 12, children: [
        for (final card in cards) SizedBox(width: w, child: card),
      ]);
    });
  }
}

class _SpendingChart extends ConsumerWidget {
  const _SpendingChart();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statuses = (ref.watch(categoryStatusProvider).value ?? const [])
        .where((s) => s.spentCents > 0)
        .toList();
    final total = statuses.fold<int>(0, (a, s) => a + s.spentCents);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Spending by category',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          if (statuses.isEmpty)
            const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('No spending this month.')))
          else
            Wrap(
              spacing: 24,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                SizedBox(
                  width: 220,
                  height: 220,
                  child: PieChart(PieChartData(
                    centerSpaceRadius: 60,
                    sectionsSpace: 2,
                    sections: [
                      for (final s in statuses)
                        PieChartSectionData(
                          value: s.spentCents.toDouble(),
                          color: Color(s.category.colorHex),
                          radius: 36,
                          showTitle: false,
                        ),
                    ],
                  )),
                ),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  for (final s in statuses)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.circle, size: 12, color: Color(s.category.colorHex)),
                        const SizedBox(width: 8),
                        Text(
                            '${s.category.name}  ${formatCents(s.spentCents)} (${(s.spentCents * 100 / total).toStringAsFixed(0)}%)'),
                      ]),
                    ),
                ]),
              ],
            ),
        ]),
      ),
    );
  }
}

class _Snapshots extends ConsumerWidget {
  const _Snapshots();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = [...(ref.watch(goalsProvider).value ?? const <FinancialGoal>[])]
      ..sort((a, b) => (b.currentSavedCents / (b.targetAmountCents == 0 ? 1 : b.targetAmountCents))
          .compareTo(a.currentSavedCents / (a.targetAmountCents == 0 ? 1 : a.targetAmountCents)));
    final plan = ref.watch(debtPlanProvider);
    final debtCard = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Debt', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (plan == null || plan.totalBalanceCents == 0)
            const Text('No outstanding debt.')
          else ...[
            Text('Total: ${formatCents(plan.totalBalanceCents)}'),
            Text(plan.debtFreeDate == null
                ? 'Debt-free date: never at current payments'
                : 'Debt-free: ${DateFormat.yMMMM().format(plan.debtFreeDate!)}'),
          ],
        ]),
      ),
    );
    final goalsCard = Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Top goals', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          if (goals.isEmpty) const Text('No goals yet.'),
          for (final g in goals.take(3))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(g.name),
                const SizedBox(height: 4),
                LinearProgressIndicator(
                  value: g.targetAmountCents <= 0
                      ? 1
                      : (g.currentSavedCents / g.targetAmountCents).clamp(0.0, 1.0),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
              ]),
            ),
        ]),
      ),
    );
    return LayoutBuilder(builder: (context, c) {
      if (c.maxWidth < 700) {
        return Column(children: [debtCard, const SizedBox(height: 12), goalsCard]);
      }
      return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: debtCard),
        const SizedBox(width: 12),
        Expanded(child: goalsCard),
      ]);
    });
  }
}

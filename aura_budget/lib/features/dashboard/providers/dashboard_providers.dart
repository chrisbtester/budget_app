import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../budget/providers/budget_providers.dart';
import '../../debt/providers/debt_providers.dart';
import '../../goals/providers/goals_providers.dart';

class DashboardSummary {
  final int incomeCents;
  final int spentCents;
  final int debtMinimumsCents;
  final int goalContributionsCents;
  const DashboardSummary(this.incomeCents, this.spentCents,
      this.debtMinimumsCents, this.goalContributionsCents);

  int get remainingCents =>
      incomeCents - spentCents - debtMinimumsCents - goalContributionsCents;
}

final dashboardSummaryProvider = Provider<DashboardSummary?>((ref) {
  final income = ref.watch(incomeProvider).value;
  final txs = ref.watch(monthTransactionsProvider).value;
  final debts = ref.watch(debtsProvider).value;
  final goals = ref.watch(goalsProvider).value;
  if (income == null || txs == null || debts == null || goals == null) {
    return null;
  }
  return DashboardSummary(
    income.fold(0, (a, i) => a + i.amountCents),
    txs.fold(0, (a, t) => a + t.amountCents),
    debts.fold(0, (a, d) => a + d.minimumPaymentCents + d.extraMonthlyPaymentCents),
    goals.fold(0, (a, g) => a + g.monthlyContributionCents),
  );
});

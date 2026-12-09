import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/financial_math.dart';
import '../../budget/providers/budget_providers.dart';

final debtsProvider = StreamProvider<List<Debt>>(
    (ref) => ref.watch(databaseProvider).watchDebts());

class StrategyNotifier extends Notifier<PayoffStrategy> {
  @override
  PayoffStrategy build() => PayoffStrategy.avalanche;
  void set(PayoffStrategy s) => state = s;
}

final payoffStrategyProvider =
    NotifierProvider<StrategyNotifier, PayoffStrategy>(StrategyNotifier.new);

class ExtraPaymentNotifier extends Notifier<int> {
  @override
  int build() => 0;
  void set(int cents) => state = cents < 0 ? 0 : cents;
}

/// Global extra monthly debt payment (cents) used by the simulator.
final extraDebtPaymentProvider =
    NotifierProvider<ExtraPaymentNotifier, int>(ExtraPaymentNotifier.new);

List<DebtInput> toInputs(List<Debt> debts) => [
      for (final d in debts)
        DebtInput(
          id: d.id,
          balanceCents: d.currentBalanceCents,
          aprBasisPoints: d.aprBasisPoints,
          minimumPaymentCents: d.minimumPaymentCents + d.extraMonthlyPaymentCents,
        ),
    ];

class DebtPlan {
  final PayoffSimulation selected;
  final PayoffSimulation baseline; // same strategy, no global extra
  final int totalBalanceCents;
  final int totalMinimumsCents;
  const DebtPlan(this.selected, this.baseline, this.totalBalanceCents,
      this.totalMinimumsCents);

  int? get interestSavedCents => (selected.months == null)
      ? null
      : baseline.months == null
          ? null
          : baseline.totalInterestCents - selected.totalInterestCents;

  DateTime? get debtFreeDate {
    final m = selected.months;
    if (m == null) return null;
    final n = DateTime.now();
    return DateTime(n.year, n.month + m, 1);
  }
}

final debtPlanProvider = Provider<DebtPlan?>((ref) {
  final debts = ref.watch(debtsProvider).value;
  if (debts == null) return null;
  final strategy = ref.watch(payoffStrategyProvider);
  final extra = ref.watch(extraDebtPaymentProvider);
  final inputs = toInputs(debts);
  return DebtPlan(
    simulatePayoff(debts: inputs, extraBudgetCents: extra, strategy: strategy),
    simulatePayoff(debts: inputs, extraBudgetCents: 0, strategy: strategy),
    debts.fold(0, (a, d) => a + d.currentBalanceCents),
    debts.fold(0, (a, d) => a + d.minimumPaymentCents),
  );
});

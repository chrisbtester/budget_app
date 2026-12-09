import 'dart:math' as math;

class PayoffResult {
  final int? months;
  const PayoffResult.months(int this.months);
  const PayoffResult.infinite() : months = null;
  bool get isInfinite => months == null;
}

class MonthlyDebtSnapshot {
  final int monthIndex;
  final DateTime date;
  final int remainingBalanceCents;
  final int interestPaidCents;
  final int principalPaidCents;
  const MonthlyDebtSnapshot({
    required this.monthIndex,
    required this.date,
    required this.remainingBalanceCents,
    required this.interestPaidCents,
    required this.principalPaidCents,
  });
}

/// Pure-Dart view of a debt, decoupled from the database row.
class DebtInput {
  final int id;
  final int balanceCents;
  final int aprBasisPoints;
  final int minimumPaymentCents;
  const DebtInput({
    required this.id,
    required this.balanceCents,
    required this.aprBasisPoints,
    required this.minimumPaymentCents,
  });
}

enum PayoffStrategy { snowball, avalanche }

class PayoffSimulation {
  /// Total balance at end of each month; index 0 is the starting balance.
  final List<int> totalBalanceByMonth;
  final int totalInterestCents;
  final Map<int, int> payoffMonthByDebtId;

  /// Null when debts are never paid off within the simulation cap.
  final int? months;
  const PayoffSimulation({
    required this.totalBalanceByMonth,
    required this.totalInterestCents,
    required this.payoffMonthByDebtId,
    required this.months,
  });
}

const int maxSimulationMonths = 1200;

// Stops simulations whose balance grows without bound (and avoids int overflow).
const int _divergenceCapCents = 1000000000000;

double monthlyRate(int aprBasisPoints) => aprBasisPoints / (10000 * 12);

int _interest(int balance, double r) => (balance * r).round();

PayoffResult monthsToPayoff({
  required int balanceCents,
  required int aprBasisPoints,
  required int paymentCents,
}) {
  if (balanceCents <= 0) return const PayoffResult.months(0);
  final r = monthlyRate(aprBasisPoints);
  if (paymentCents <= 0) return const PayoffResult.infinite();
  if (r == 0) return PayoffResult.months((balanceCents / paymentCents).ceil());
  if (paymentCents <= balanceCents * r) return const PayoffResult.infinite();
  final n = -math.log(1 - r * balanceCents / paymentCents) / math.log(1 + r);
  // Guard against floating-point noise just above an integer.
  return PayoffResult.months((n - 1e-9).ceil());
}

List<MonthlyDebtSnapshot> amortizationSchedule({
  required int balanceCents,
  required int aprBasisPoints,
  required int paymentCents,
  DateTime? start,
}) {
  final out = <MonthlyDebtSnapshot>[];
  if (balanceCents <= 0 || paymentCents <= 0) return out;
  final r = monthlyRate(aprBasisPoints);
  final base = start ?? DateTime.now();
  var bal = balanceCents;
  for (var i = 1; bal > 0 && i <= maxSimulationMonths; i++) {
    final interest = _interest(bal, r);
    if (paymentCents <= interest) return out; // never amortizes
    final pay = math.min(paymentCents, bal + interest);
    final principal = pay - interest;
    bal -= principal;
    out.add(MonthlyDebtSnapshot(
      monthIndex: i,
      date: DateTime(base.year, base.month + i, 1),
      remainingBalanceCents: bal,
      interestPaidCents: interest,
      principalPaidCents: principal,
    ));
  }
  return out;
}

PayoffSimulation simulatePayoff({
  required List<DebtInput> debts,
  required int extraBudgetCents,
  required PayoffStrategy strategy,
}) {
  final balances = {for (final d in debts) d.id: d.balanceCents};
  final payoffMonth = <int, int>{
    for (final d in debts)
      if (d.balanceCents <= 0) d.id: 0,
  };
  final totals = <int>[balances.values.fold(0, (a, b) => a + b)];
  var totalInterest = 0;
  var month = 0;

  while (balances.values.any((b) => b > 0) && month < maxSimulationMonths) {
    month++;
    // Accrue interest.
    for (final d in debts) {
      final b = balances[d.id]!;
      if (b <= 0) continue;
      final i = _interest(b, monthlyRate(d.aprBasisPoints));
      balances[d.id] = b + i;
      totalInterest += i;
    }
    // Pool = extra + all minimums (paid-off debts' minimums roll over).
    int pool = extraBudgetCents +
        debts.fold<int>(0, (a, d) => a + d.minimumPaymentCents);
    // Pay minimums on active debts first.
    for (final d in debts) {
      final b = balances[d.id]!;
      if (b <= 0) continue;
      final int pay = math.min(math.min(d.minimumPaymentCents, b), pool);
      balances[d.id] = b - pay;
      pool -= pay;
    }
    // Direct the remainder by strategy.
    final active = debts.where((d) => balances[d.id]! > 0).toList()
      ..sort((a, b) {
        if (strategy == PayoffStrategy.avalanche) {
          final c = b.aprBasisPoints.compareTo(a.aprBasisPoints);
          if (c != 0) return c;
        }
        return balances[a.id]!.compareTo(balances[b.id]!);
      });
    for (final d in active) {
      if (pool <= 0) break;
      final b = balances[d.id]!;
      final int pay = math.min(pool, b);
      balances[d.id] = b - pay;
      pool -= pay;
    }
    for (final d in debts) {
      if (balances[d.id]! <= 0) payoffMonth.putIfAbsent(d.id, () => month);
    }
    final total = balances.values.fold<int>(0, (a, b) => a + b);
    totals.add(total);
    if (total > _divergenceCapCents) break;
  }

  final done = balances.values.every((b) => b <= 0);
  return PayoffSimulation(
    totalBalanceByMonth: totals,
    totalInterestCents: totalInterest,
    payoffMonthByDebtId: payoffMonth,
    months: done ? month : null,
  );
}

int goalRemainingCents(int targetCents, int savedCents) =>
    math.max(0, targetCents - savedCents);

int? goalMonthsRemaining({
  required int targetCents,
  required int savedCents,
  required int monthlyContributionCents,
}) {
  if (monthlyContributionCents <= 0) return null;
  final r = goalRemainingCents(targetCents, savedCents);
  return (r / monthlyContributionCents).ceil();
}

DateTime? goalProjectedCompletion({
  required int targetCents,
  required int savedCents,
  required int monthlyContributionCents,
  DateTime? now,
}) {
  final m = goalMonthsRemaining(
    targetCents: targetCents,
    savedCents: savedCents,
    monthlyContributionCents: monthlyContributionCents,
  );
  if (m == null) return null;
  final n = now ?? DateTime.now();
  return DateTime(n.year, n.month + m, n.day);
}

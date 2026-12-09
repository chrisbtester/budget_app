import 'package:flutter_test/flutter_test.dart';
import 'package:aura_budget/core/utils/financial_math.dart';

void main() {
  group('monthsToPayoff', () {
    test('0% APR uses simple division', () {
      final r = monthsToPayoff(
          balanceCents: 100000, aprBasisPoints: 0, paymentCents: 30000);
      expect(r.months, 4);
    });

    test('payment below interest is infinite', () {
      final r = monthsToPayoff(
          balanceCents: 1000000, aprBasisPoints: 2400, paymentCents: 20000);
      expect(r.isInfinite, isTrue);
    });

    test('standard amortization formula', () {
      // $10,000 at 12% APR, $500/mo ≈ 23 months.
      final r = monthsToPayoff(
          balanceCents: 1000000, aprBasisPoints: 1200, paymentCents: 50000);
      expect(r.months, 23);
    });
  });

  group('amortizationSchedule', () {
    test('ends at zero and matches formula', () {
      final s = amortizationSchedule(
          balanceCents: 1000000, aprBasisPoints: 1200, paymentCents: 50000);
      expect(s.last.remainingBalanceCents, 0);
      expect(s.length, inInclusiveRange(23, 24));
      expect(s.first.interestPaidCents, 10000);
    });

    test('empty when payment cannot cover interest', () {
      expect(
          amortizationSchedule(
              balanceCents: 1000000, aprBasisPoints: 2400, paymentCents: 100),
          isEmpty);
    });
  });

  group('simulatePayoff', () {
    const debts = [
      DebtInput(id: 1, balanceCents: 50000, aprBasisPoints: 1000, minimumPaymentCents: 2500),
      DebtInput(id: 2, balanceCents: 300000, aprBasisPoints: 2500, minimumPaymentCents: 6000),
    ];

    test('rolls over minimums and clears all debt', () {
      final s = simulatePayoff(
          debts: debts, extraBudgetCents: 10000, strategy: PayoffStrategy.snowball);
      expect(s.months, isNotNull);
      expect(s.totalBalanceByMonth.last, 0);
      expect(s.payoffMonthByDebtId[1]!, lessThan(s.payoffMonthByDebtId[2]!));
    });

    test('avalanche costs no more interest than snowball', () {
      final a = simulatePayoff(
          debts: debts, extraBudgetCents: 10000, strategy: PayoffStrategy.avalanche);
      final b = simulatePayoff(
          debts: debts, extraBudgetCents: 10000, strategy: PayoffStrategy.snowball);
      expect(a.totalInterestCents, lessThanOrEqualTo(b.totalInterestCents));
    });

    test('extra payment shortens timeline', () {
      final none = simulatePayoff(
          debts: debts, extraBudgetCents: 0, strategy: PayoffStrategy.avalanche);
      final extra = simulatePayoff(
          debts: debts, extraBudgetCents: 10000, strategy: PayoffStrategy.avalanche);
      expect(extra.months!, lessThan(none.months!));
    });

    test('unpayable debt reports null months', () {
      final s = simulatePayoff(
        debts: const [
          DebtInput(id: 1, balanceCents: 1000000, aprBasisPoints: 3600, minimumPaymentCents: 100),
        ],
        extraBudgetCents: 0,
        strategy: PayoffStrategy.avalanche,
      );
      expect(s.months, isNull);
    });
  });

  group('goals', () {
    test('months remaining', () {
      expect(
          goalMonthsRemaining(
              targetCents: 100000, savedCents: 25000, monthlyContributionCents: 20000),
          4);
    });
    test('no contribution is indefinite', () {
      expect(
          goalMonthsRemaining(
              targetCents: 100000, savedCents: 0, monthlyContributionCents: 0),
          isNull);
    });
    test('already funded is zero months', () {
      expect(
          goalMonthsRemaining(
              targetCents: 100, savedCents: 500, monthlyContributionCents: 10),
          0);
    });
  });
}

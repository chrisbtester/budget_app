import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/financial_math.dart';
import '../../../shared/widgets/money_field.dart';
import '../../../shared/widgets/summary_card.dart';
import '../data/debt_repository.dart';
import '../providers/debt_providers.dart';
import 'widgets/payoff_timeline_chart.dart';

class DebtScreen extends ConsumerWidget {
  const DebtScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final debts = ref.watch(debtsProvider).value ?? const <Debt>[];
    final plan = ref.watch(debtPlanProvider);
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add-debt',
        onPressed: () => showDebtDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Add debt'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          Text('Debt Payoff', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),
          if (debts.isEmpty)
            const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: Text('No debts tracked. Nice!')))
          else if (plan != null) ...[
            _Summary(plan: plan),
            const SizedBox(height: 12),
            const _StrategyControls(),
            const SizedBox(height: 12),
            if (plan.selected.months == null)
              Card(
                color: Theme.of(context).colorScheme.errorContainer,
                child: const ListTile(
                  leading: Icon(Icons.warning_amber),
                  title: Text(
                      'Some payments do not cover monthly interest. Increase payments to ever pay these off.'),
                ),
              ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Payoff trajectory',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  PayoffTimelineChart(balances: plan.selected.totalBalanceByMonth),
                ]),
              ),
            ),
            const SizedBox(height: 12),
            LayoutBuilder(builder: (context, c) {
              final cols = c.maxWidth >= 800 ? 2 : 1;
              final w = (c.maxWidth - (cols - 1) * 12) / cols;
              return Wrap(spacing: 12, runSpacing: 12, children: [
                for (final d in debts)
                  SizedBox(width: w, child: _DebtCard(debt: d, plan: plan)),
              ]);
            }),
          ],
        ],
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  final DebtPlan plan;
  const _Summary({required this.plan});

  @override
  Widget build(BuildContext context) {
    final date = plan.debtFreeDate;
    final saved = plan.interestSavedCents;
    final cards = [
      SummaryCard(
          label: 'Total debt',
          value: formatCents(plan.totalBalanceCents),
          icon: Icons.account_balance),
      SummaryCard(
          label: 'Monthly minimums',
          value: formatCents(plan.totalMinimumsCents),
          icon: Icons.payments_outlined),
      SummaryCard(
          label: 'Debt-free date',
          value: date == null ? 'Never' : DateFormat.yMMM().format(date),
          icon: Icons.flag_outlined),
      SummaryCard(
          label: 'Interest saved',
          value: saved == null ? '—' : formatCents(saved),
          icon: Icons.trending_down),
    ];
    return LayoutBuilder(builder: (context, c) {
      final cols = c.maxWidth >= 800 ? 4 : 2;
      final w = (c.maxWidth - (cols - 1) * 12) / cols;
      return Wrap(spacing: 12, runSpacing: 12, children: [
        for (final card in cards) SizedBox(width: w, child: card),
      ]);
    });
  }
}

class _StrategyControls extends ConsumerStatefulWidget {
  const _StrategyControls();
  @override
  ConsumerState<_StrategyControls> createState() => _StrategyControlsState();
}

class _StrategyControlsState extends ConsumerState<_StrategyControls> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(
        text: centsToInput(ref.read(extraDebtPaymentProvider)));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strategy = ref.watch(payoffStrategyProvider);
    final extra = ref.watch(extraDebtPaymentProvider);
    final notifier = ref.read(extraDebtPaymentProvider.notifier);
    const maxExtra = 200000;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SegmentedButton<PayoffStrategy>(
            segments: const [
              ButtonSegment(
                  value: PayoffStrategy.snowball,
                  label: Text('Snowball'),
                  tooltip: 'Lowest balance first'),
              ButtonSegment(
                  value: PayoffStrategy.avalanche,
                  label: Text('Avalanche'),
                  tooltip: 'Highest APR first'),
            ],
            selected: {strategy},
            onSelectionChanged: (s) =>
                ref.read(payoffStrategyProvider.notifier).set(s.first),
          ),
          const SizedBox(height: 16),
          Text('Extra monthly debt payment: ${formatCents(extra)}'),
          Row(children: [
            Expanded(
              child: Slider(
                value: extra.clamp(0, maxExtra).toDouble(),
                max: maxExtra.toDouble(),
                divisions: 200,
                label: formatCents(extra, whole: true),
                onChanged: (v) {
                  notifier.set(v.round());
                  _ctrl.text = centsToInput(v.round());
                },
              ),
            ),
            SizedBox(
              width: 120,
              child: TextField(
                controller: _ctrl,
                decoration: const InputDecoration(prefixText: r'$ ', isDense: true),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [CurrencyInputFormatter()],
                onChanged: (v) => notifier.set(parseCents(v) ?? 0),
              ),
            ),
          ]),
        ]),
      ),
    );
  }
}

Future<void> showDebtDialog(BuildContext context, WidgetRef ref, [Debt? debt]) {
  final name = TextEditingController(text: debt?.name ?? '');
  final balance = TextEditingController(
      text: debt == null ? '' : centsToInput(debt.currentBalanceCents));
  final apr = TextEditingController(
      text: debt == null ? '' : (debt.aprBasisPoints / 100).toStringAsFixed(2));
  final minimum = TextEditingController(
      text: debt == null ? '' : centsToInput(debt.minimumPaymentCents));
  final extra = TextEditingController(
      text: debt == null ? '' : centsToInput(debt.extraMonthlyPaymentCents));
  return showFormDialog(
    context: context,
    title: debt == null ? 'Add debt' : 'Edit debt',
    formKey: GlobalKey<FormState>(),
    fields: (_) => [
      TextFormField(
          controller: name,
          decoration: const InputDecoration(labelText: 'Name'),
          validator: requiredValidator),
      MoneyField(controller: balance, label: 'Current balance'),
      TextFormField(
        controller: apr,
        decoration: const InputDecoration(labelText: 'APR', suffixText: '%'),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [CurrencyInputFormatter()],
        validator: (v) => (v == null || double.tryParse(v) == null) ? 'Required' : null,
      ),
      MoneyField(controller: minimum, label: 'Minimum payment'),
      MoneyField(controller: extra, label: 'Extra monthly payment', required: false),
    ],
    onSave: () {
      final repo = ref.read(debtRepositoryProvider);
      final bp = (double.parse(apr.text) * 100).round();
      final x = parseCents(extra.text) ?? 0;
      return debt == null
          ? repo.add(name.text.trim(), parseCents(balance.text)!, bp,
              parseCents(minimum.text)!, x)
          : repo.update(debt.copyWith(
              name: name.text.trim(),
              currentBalanceCents: parseCents(balance.text)!,
              aprBasisPoints: bp,
              minimumPaymentCents: parseCents(minimum.text)!,
              extraMonthlyPaymentCents: x));
    },
  );
}

class _DebtCard extends ConsumerWidget {
  final Debt debt;
  final DebtPlan plan;
  const _DebtCard({required this.debt, required this.plan});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = plan.selected.payoffMonthByDebtId[debt.id];
    final individual = monthsToPayoff(
        balanceCents: debt.currentBalanceCents,
        aprBasisPoints: debt.aprBasisPoints,
        paymentCents: debt.minimumPaymentCents + debt.extraMonthlyPaymentCents);
    final t = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(debt.name, style: t.textTheme.titleMedium)),
            IconButton(
                tooltip: 'Edit',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => showDebtDialog(context, ref, debt)),
            IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => ref.read(debtRepositoryProvider).delete(debt.id)),
          ]),
          Text('Balance: ${formatCents(debt.currentBalanceCents)}'),
          Text('APR: ${formatApr(debt.aprBasisPoints)}'),
          Text('Minimum: ${formatCents(debt.minimumPaymentCents)}'),
          const SizedBox(height: 8),
          if (individual.isInfinite)
            Text('Payment does not cover monthly interest',
                style: TextStyle(color: t.colorScheme.error))
          else
            Text('Paid off alone in ${individual.months} months'),
          Text(month == null
              ? 'With plan: never'
              : 'With plan: month $month'),
        ]),
      ),
    );
  }
}

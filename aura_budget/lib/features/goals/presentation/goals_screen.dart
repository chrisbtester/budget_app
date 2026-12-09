import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/financial_math.dart';
import '../../../shared/widgets/money_field.dart';
import '../data/goals_repository.dart';
import '../providers/goals_providers.dart';

class GoalsScreen extends ConsumerWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider).value ?? const [];
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add-goal',
        onPressed: () => showGoalDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('New goal'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
        children: [
          Text('Goals', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),
          if (goals.isEmpty)
            const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: Text('No goals yet. Create one!'))),
          LayoutBuilder(builder: (context, c) {
            final cols = c.maxWidth >= 800 ? 2 : 1;
            final w = (c.maxWidth - (cols - 1) * 12) / cols;
            return Wrap(spacing: 12, runSpacing: 12, children: [
              for (final g in goals) SizedBox(width: w, child: GoalCard(goal: g)),
            ]);
          }),
        ],
      ),
    );
  }
}

Future<void> showGoalDialog(BuildContext context, WidgetRef ref,
    [FinancialGoal? goal]) {
  final name = TextEditingController(text: goal?.name ?? '');
  final target = TextEditingController(
      text: goal == null ? '' : centsToInput(goal.targetAmountCents));
  final saved = TextEditingController(
      text: goal == null ? '' : centsToInput(goal.currentSavedCents));
  final monthly = TextEditingController(
      text: goal == null ? '' : centsToInput(goal.monthlyContributionCents));
  return showFormDialog(
    context: context,
    title: goal == null ? 'New goal' : 'Edit goal',
    formKey: GlobalKey<FormState>(),
    fields: (_) => [
      TextFormField(
          controller: name,
          decoration: const InputDecoration(labelText: 'Name'),
          validator: requiredValidator),
      MoneyField(controller: target, label: 'Target amount'),
      MoneyField(controller: saved, label: 'Saved so far', required: false),
      MoneyField(
          controller: monthly, label: 'Monthly contribution', required: false),
    ],
    onSave: () {
      final repo = ref.read(goalsRepositoryProvider);
      final t = parseCents(target.text)!;
      final s = parseCents(saved.text) ?? 0;
      final m = parseCents(monthly.text) ?? 0;
      return goal == null
          ? repo.add(name.text.trim(), t, s, m, null)
          : repo.update(goal.copyWith(
              name: name.text.trim(),
              targetAmountCents: t,
              currentSavedCents: s,
              monthlyContributionCents: m));
    },
  );
}

class GoalCard extends ConsumerWidget {
  final FinancialGoal goal;
  const GoalCard({super.key, required this.goal});

  Future<void> _addFunds(BuildContext context, WidgetRef ref) {
    final ctrl = TextEditingController();
    return showFormDialog(
      context: context,
      title: 'Add funds to ${goal.name}',
      formKey: GlobalKey<FormState>(),
      fields: (_) => [MoneyField(controller: ctrl, label: 'Amount')],
      onSave: () =>
          ref.read(goalsRepositoryProvider).addFunds(goal.id, parseCents(ctrl.text)!),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final progress = goal.targetAmountCents <= 0
        ? 1.0
        : (goal.currentSavedCents / goal.targetAmountCents).clamp(0.0, 1.0);
    final done = goal.currentSavedCents >= goal.targetAmountCents;
    final date = goalProjectedCompletion(
        targetCents: goal.targetAmountCents,
        savedCents: goal.currentSavedCents,
        monthlyContributionCents: goal.monthlyContributionCents);
    final badge = done
        ? 'Goal reached 🎉'
        : date == null
            ? 'Estimated Completion: Indefinite'
            : 'Estimated Completion: ${DateFormat.yMMMM().format(date)}';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(
                child: Text(goal.name, style: t.textTheme.titleMedium)),
            PopupMenuButton<String>(
              onSelected: (v) {
                if (v == 'edit') showGoalDialog(context, ref, goal);
                if (v == 'delete') {
                  ref.read(goalsRepositoryProvider).delete(goal.id);
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit')),
                PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ]),
          const SizedBox(height: 8),
          LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              borderRadius: BorderRadius.circular(5)),
          const SizedBox(height: 8),
          Text(
              '${formatCents(goal.currentSavedCents)} of ${formatCents(goal.targetAmountCents)}'),
          const SizedBox(height: 8),
          Chip(
              avatar: const Icon(Icons.event, size: 16),
              label: Text(badge)),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonalIcon(
              onPressed: () => _addFunds(context, ref),
              icon: const Icon(Icons.add),
              label: const Text('Add Funds'),
            ),
          ),
        ]),
      ),
    );
  }
}

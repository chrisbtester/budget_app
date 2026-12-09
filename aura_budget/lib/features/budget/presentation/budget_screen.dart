import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../shared/widgets/money_field.dart';
import '../../../shared/widgets/responsive_scaffold.dart';
import '../data/budget_repository.dart';
import '../providers/budget_providers.dart';
import 'widgets/category_progress_tile.dart';

class BudgetScreen extends ConsumerWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: const [
        MonthHeader(title: 'Budget'),
        _IncomeSection(),
        _CategorySection(),
        _LedgerSection(),
      ],
    );
  }
}

class _IncomeSection extends ConsumerWidget {
  const _IncomeSection();

  Future<void> _edit(BuildContext context, WidgetRef ref, String month,
      [MonthlyIncomeData? row]) {
    final name = TextEditingController(text: row?.sourceName ?? '');
    final amount = TextEditingController(
        text: row == null ? '' : centsToInput(row.amountCents));
    return showFormDialog(
      context: context,
      title: row == null ? 'Add income' : 'Edit income',
      formKey: GlobalKey<FormState>(),
      fields: (_) => [
        TextFormField(
            controller: name,
            decoration: const InputDecoration(labelText: 'Source'),
            validator: requiredValidator),
        MoneyField(controller: amount, label: 'Amount'),
      ],
      onSave: () {
        final repo = ref.read(budgetRepositoryProvider);
        final cents = parseCents(amount.text)!;
        return row == null
            ? repo.addIncome(month, name.text.trim(), cents)
            : repo.updateIncome(row.copyWith(
                sourceName: name.text.trim(), amountCents: cents));
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(selectedMonthProvider);
    final income = ref.watch(incomeProvider).value ?? const [];
    final total = income.fold<int>(0, (a, i) => a + i.amountCents);
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: ExpansionTile(
        initiallyExpanded: true,
        shape: const Border(),
        title: const Text('Income'),
        subtitle: Text(formatCents(total)),
        children: [
          for (final i in income)
            ListTile(
              title: Text(i.sourceName),
              subtitle: Text(formatCents(i.amountCents)),
              onTap: () => _edit(context, ref, month, i),
              trailing: IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline),
                onPressed: () =>
                    ref.read(budgetRepositoryProvider).deleteIncome(i.id),
              ),
            ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => _edit(context, ref, month),
              icon: const Icon(Icons.add),
              label: const Text('Add income source'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategorySection extends ConsumerWidget {
  const _CategorySection();

  Future<void> _editLimit(BuildContext context, WidgetRef ref, String month,
      CategoryBudgetStatus s) {
    final ctrl = TextEditingController(text: centsToInput(s.allocatedCents));
    return showFormDialog(
      context: context,
      title: '${s.category.name} – ${formatMonthLabel(month)}',
      formKey: GlobalKey<FormState>(),
      fields: (_) => [MoneyField(controller: ctrl, label: 'Monthly limit')],
      onSave: () => ref
          .read(budgetRepositoryProvider)
          .setAllocation(s.category.id, month, parseCents(ctrl.text)!),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final month = ref.watch(selectedMonthProvider);
    final statuses = ref.watch(categoryStatusProvider).value ?? const [];
    final filter = ref.watch(selectedCategoryFilterProvider);
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(children: [
          const ListTile(title: Text('Categories')),
          for (final s in statuses)
            CategoryProgressTile(
              status: s,
              selected: filter == s.category.id,
              onTap: () => ref
                  .read(selectedCategoryFilterProvider.notifier)
                  .toggle(s.category.id),
              onEditLimit: () => _editLimit(context, ref, month, s),
            ),
        ]),
      ),
    );
  }
}

class _LedgerSection extends ConsumerWidget {
  const _LedgerSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final txs = ref.watch(transactionsProvider).value ?? const [];
    final cats = {
      for (final c in ref.watch(categoriesProvider).value ?? const <Category>[])
        c.id: c
    };
    final filter = ref.watch(selectedCategoryFilterProvider);
    final repo = ref.read(budgetRepositoryProvider);
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(children: [
        ListTile(
          title: Text(filter == null
              ? 'Transactions'
              : 'Transactions · ${cats[filter]?.name ?? ''}'),
          trailing: filter == null
              ? null
              : TextButton(
                  onPressed: ref.read(selectedCategoryFilterProvider.notifier).clear,
                  child: const Text('Clear filter')),
        ),
        if (txs.isEmpty)
          const Padding(
              padding: EdgeInsets.all(24), child: Text('No transactions yet.')),
        for (final t in txs)
          Dismissible(
            key: ValueKey('tx-${t.id}'),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 16),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) => repo.deleteTransaction(t.id),
            child: GestureDetector(
              onSecondaryTapUp: (d) async {
                final pos = d.globalPosition;
                final choice = await showMenu<String>(
                  context: context,
                  position: RelativeRect.fromLTRB(pos.dx, pos.dy, pos.dx, pos.dy),
                  items: const [PopupMenuItem(value: 'delete', child: Text('Delete'))],
                );
                if (choice == 'delete') repo.deleteTransaction(t.id);
              },
              child: ListTile(
                hoverColor:
                    Theme.of(context).colorScheme.primary.withValues(alpha: 0.06),
                title: Text(t.title),
                subtitle: Text(
                    '${cats[t.categoryId]?.name ?? 'Unknown'} · ${DateFormat.MMMd().format(t.date)}'),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text(formatCents(t.amountCents)),
                  IconButton(
                    tooltip: 'Delete',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => repo.deleteTransaction(t.id),
                  ),
                ]),
              ),
            ),
          ),
      ]),
    );
  }
}

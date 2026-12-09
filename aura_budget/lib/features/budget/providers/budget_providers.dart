import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

class SelectedMonthNotifier extends Notifier<String> {
  @override
  String build() => monthKey(DateTime.now());

  void shift(int delta) {
    final p = state.split('-');
    state = monthKey(DateTime(int.parse(p[0]), int.parse(p[1]) + delta));
  }
}

final selectedMonthProvider =
    NotifierProvider<SelectedMonthNotifier, String>(SelectedMonthNotifier.new);

final selectedCategoryFilterProvider =
    NotifierProvider<_CategoryFilter, int?>(_CategoryFilter.new);

class _CategoryFilter extends Notifier<int?> {
  @override
  int? build() => null;
  void toggle(int id) => state = state == id ? null : id;
  void clear() => state = null;
}

final incomeProvider = StreamProvider<List<MonthlyIncomeData>>((ref) =>
    ref.watch(databaseProvider).watchIncome(ref.watch(selectedMonthProvider)));

final categoriesProvider = StreamProvider<List<Category>>(
    (ref) => ref.watch(databaseProvider).watchCategories());

final categoryStatusProvider = StreamProvider<List<CategoryBudgetStatus>>(
    (ref) => ref
        .watch(databaseProvider)
        .watchCategoryStatus(ref.watch(selectedMonthProvider)));

final transactionsProvider = StreamProvider<List<Transaction>>((ref) =>
    ref.watch(databaseProvider).watchTransactions(
        ref.watch(selectedMonthProvider),
        categoryId: ref.watch(selectedCategoryFilterProvider)));

/// All of the month's transactions regardless of category filter.
final monthTransactionsProvider = StreamProvider<List<Transaction>>((ref) => ref
    .watch(databaseProvider)
    .watchTransactions(ref.watch(selectedMonthProvider)));

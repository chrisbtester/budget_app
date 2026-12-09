import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../providers/budget_providers.dart';

class BudgetRepository {
  final AppDatabase _db;
  BudgetRepository(this._db);

  Future<void> addIncome(String month, String source, int cents) =>
      _db.addIncome(month, source, cents);
  Future<void> updateIncome(MonthlyIncomeData row) => _db.updateIncome(row);
  Future<void> deleteIncome(int id) => _db.deleteIncome(id);
  Future<void> setAllocation(int categoryId, String month, int cents) =>
      _db.setMonthlyAllocation(categoryId, month, cents);
  Future<void> addTransaction({
    required int categoryId,
    required int amountCents,
    required String title,
    required DateTime date,
    String? notes,
  }) =>
      _db.addTransaction(
          categoryId: categoryId,
          amountCents: amountCents,
          title: title,
          date: date,
          notes: notes);
  Future<void> deleteTransaction(int id) => _db.deleteTransaction(id);
}

final budgetRepositoryProvider =
    Provider((ref) => BudgetRepository(ref.watch(databaseProvider)));

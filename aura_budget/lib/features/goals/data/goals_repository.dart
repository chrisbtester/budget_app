import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../budget/providers/budget_providers.dart';

class GoalsRepository {
  final AppDatabase _db;
  GoalsRepository(this._db);

  Future<void> add(String name, int target, int saved, int monthly,
          DateTime? targetDate) =>
      _db.addGoal(FinancialGoalsCompanion.insert(
        name: name,
        targetAmountCents: target,
        currentSavedCents: Value(saved),
        monthlyContributionCents: Value(monthly),
        targetDate: Value(targetDate),
      ));
  Future<void> update(FinancialGoal g) => _db.updateGoal(g);
  Future<void> delete(int id) => _db.deleteGoal(id);
  Future<void> addFunds(int id, int cents) => _db.addFunds(id, cents);
}

final goalsRepositoryProvider =
    Provider((ref) => GoalsRepository(ref.watch(databaseProvider)));

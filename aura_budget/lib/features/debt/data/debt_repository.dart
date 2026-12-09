import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../budget/providers/budget_providers.dart';

class DebtRepository {
  final AppDatabase _db;
  DebtRepository(this._db);

  Future<void> add(String name, int balance, int aprBp, int minimum, int extra) =>
      _db.addDebt(DebtsCompanion.insert(
        name: name,
        currentBalanceCents: balance,
        aprBasisPoints: aprBp,
        minimumPaymentCents: minimum,
        extraMonthlyPaymentCents: Value(extra),
      ));
  Future<void> update(Debt d) => _db.updateDebt(d);
  Future<void> delete(int id) => _db.deleteDebt(id);
}

final debtRepositoryProvider =
    Provider((ref) => DebtRepository(ref.watch(databaseProvider)));

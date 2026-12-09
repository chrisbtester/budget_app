import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class MonthlyIncome extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get monthYear => text()();
  TextColumn get sourceName => text()();
  IntColumn get amountCents => integer()();
}

class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get iconCodePoint => integer()();
  IntColumn get colorHex => integer()();
  IntColumn get defaultMonthlyLimitCents => integer()();
  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
}

class MonthlyCategoryBudgets extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoryId => integer().references(Categories, #id)();
  TextColumn get monthYear => text()();
  IntColumn get allocatedCents => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {categoryId, monthYear},
      ];
}

class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoryId => integer().references(Categories, #id)();
  IntColumn get amountCents => integer()();
  TextColumn get title => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get monthYear => text()();
  TextColumn get notes => text().nullable()();
}

class FinancialGoals extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get targetAmountCents => integer()();
  IntColumn get currentSavedCents => integer().withDefault(const Constant(0))();
  IntColumn get monthlyContributionCents =>
      integer().withDefault(const Constant(0))();
  DateTimeColumn get targetDate => dateTime().nullable()();
}

class Debts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get currentBalanceCents => integer()();
  IntColumn get aprBasisPoints => integer()();
  IntColumn get minimumPaymentCents => integer()();
  IntColumn get extraMonthlyPaymentCents =>
      integer().withDefault(const Constant(0))();
}

String monthKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}';

/// A category with its effective allocation and spending for a month.
class CategoryBudgetStatus {
  final Category category;
  final int allocatedCents;
  final int spentCents;
  const CategoryBudgetStatus(this.category, this.allocatedCents, this.spentCents);
}

@DriftDatabase(tables: [
  MonthlyIncome,
  Categories,
  MonthlyCategoryBudgets,
  Transactions,
  FinancialGoals,
  Debts,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await customStatement(
              'CREATE INDEX idx_income_month ON monthly_income (month_year)');
          await customStatement(
              'CREATE INDEX idx_tx_month ON transactions (month_year)');
          await seedDefaults();
        },
      );

  Future<void> seedDefaults() async {
    final existing = await (select(categories)..limit(1)).get();
    if (existing.isNotEmpty) return;
    const seeds = <(String, int, int, int)>[
      ('Housing', 0xe318, 0xFF5C6BC0, 150000),
      ('Food & Groceries', 0xe56c, 0xFF66BB6A, 60000),
      ('Transportation', 0xe1d7, 0xFFFFA726, 30000),
      ('Utilities', 0xe3a8, 0xFF26C6DA, 25000),
      ('Entertainment', 0xe40f, 0xFFAB47BC, 15000),
      ('Healthcare', 0xe3f3, 0xFFEF5350, 10000),
      ('Savings', 0xe4ac, 0xFF8D6E63, 20000),
    ];
    await batch((b) {
      b.insertAll(categories, [
        for (final s in seeds)
          CategoriesCompanion.insert(
            name: s.$1,
            iconCodePoint: s.$2,
            colorHex: s.$3,
            defaultMonthlyLimitCents: s.$4,
          ),
      ]);
    });
  }

  // ---- Income ----
  Stream<List<MonthlyIncomeData>> watchIncome(String month) =>
      (select(monthlyIncome)..where((t) => t.monthYear.equals(month))).watch();
  Future<int> addIncome(String month, String source, int cents) =>
      into(monthlyIncome).insert(MonthlyIncomeCompanion.insert(
          monthYear: month, sourceName: source, amountCents: cents));
  Future<void> updateIncome(MonthlyIncomeData row) =>
      update(monthlyIncome).replace(row);
  Future<int> deleteIncome(int id) =>
      (delete(monthlyIncome)..where((t) => t.id.equals(id))).go();

  // ---- Categories & budgets ----
  Stream<List<Category>> watchCategories() =>
      (select(categories)..where((c) => c.isArchived.equals(false))).watch();

  Stream<List<CategoryBudgetStatus>> watchCategoryStatus(String month) {
    final cats = watchCategories();
    final overrides = (select(monthlyCategoryBudgets)
          ..where((t) => t.monthYear.equals(month)))
        .watch();
    final txs = (select(transactions)..where((t) => t.monthYear.equals(month)))
        .watch();
    return _combine3(cats, overrides, txs, (c, o, t) {
      final alloc = {for (final r in o) r.categoryId: r.allocatedCents};
      final spent = <int, int>{};
      for (final tx in t) {
        spent[tx.categoryId] = (spent[tx.categoryId] ?? 0) + tx.amountCents;
      }
      return [
        for (final cat in c)
          CategoryBudgetStatus(cat,
              alloc[cat.id] ?? cat.defaultMonthlyLimitCents, spent[cat.id] ?? 0),
      ];
    });
  }

  Future<void> setMonthlyAllocation(int categoryId, String month, int cents) =>
      into(monthlyCategoryBudgets).insertOnConflictUpdate(
        MonthlyCategoryBudgetsCompanion.insert(
            categoryId: categoryId, monthYear: month, allocatedCents: cents),
      ).then((_) {});

  // ---- Transactions ----
  Stream<List<Transaction>> watchTransactions(String month, {int? categoryId}) {
    final q = select(transactions)
      ..where((t) => t.monthYear.equals(month))
      ..orderBy([(t) => OrderingTerm.desc(t.date)]);
    if (categoryId != null) q.where((t) => t.categoryId.equals(categoryId));
    return q.watch();
  }

  Future<int> addTransaction({
    required int categoryId,
    required int amountCents,
    required String title,
    required DateTime date,
    String? notes,
  }) =>
      into(transactions).insert(TransactionsCompanion.insert(
        categoryId: categoryId,
        amountCents: amountCents,
        title: title,
        date: date,
        monthYear: monthKey(date),
        notes: Value(notes),
      ));
  Future<int> deleteTransaction(int id) =>
      (delete(transactions)..where((t) => t.id.equals(id))).go();

  // ---- Goals ----
  Stream<List<FinancialGoal>> watchGoals() => select(financialGoals).watch();
  Future<int> addGoal(FinancialGoalsCompanion g) =>
      into(financialGoals).insert(g);
  Future<void> updateGoal(FinancialGoal g) => update(financialGoals).replace(g);
  Future<int> deleteGoal(int id) =>
      (delete(financialGoals)..where((t) => t.id.equals(id))).go();
  Future<void> addFunds(int id, int cents) async {
    final g = await (select(financialGoals)..where((t) => t.id.equals(id)))
        .getSingle();
    await update(financialGoals).replace(
        g.copyWith(currentSavedCents: g.currentSavedCents + cents));
  }

  // ---- Debts ----
  Stream<List<Debt>> watchDebts() => select(debts).watch();
  Future<int> addDebt(DebtsCompanion d) => into(debts).insert(d);
  Future<void> updateDebt(Debt d) => update(debts).replace(d);
  Future<int> deleteDebt(int id) =>
      (delete(debts)..where((t) => t.id.equals(id))).go();
}

Stream<R> _combine3<A, B, C, R>(
    Stream<A> a, Stream<B> b, Stream<C> c, R Function(A, B, C) f) {
  late StreamController<R> controller;
  A? va;
  B? vb;
  C? vc;
  var ha = false, hb = false, hc = false;
  final subs = <StreamSubscription<dynamic>>[];
  void emit() {
    if (ha && hb && hc) controller.add(f(va as A, vb as B, vc as C));
  }

  controller = StreamController<R>(
    onListen: () {
      subs.add(a.listen((v) {
        va = v;
        ha = true;
        emit();
      }, onError: controller.addError));
      subs.add(b.listen((v) {
        vb = v;
        hb = true;
        emit();
      }, onError: controller.addError));
      subs.add(c.listen((v) {
        vc = v;
        hc = true;
        emit();
      }, onError: controller.addError));
    },
    onCancel: () async {
      for (final s in subs) {
        await s.cancel();
      }
    },
  );
  return controller.stream;
}

LazyDatabase _openConnection() => LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      return NativeDatabase.createInBackground(
          File(p.join(dir.path, 'aura_budget.sqlite')));
    });

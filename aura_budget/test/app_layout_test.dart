import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aura_budget/app.dart';
import 'package:aura_budget/core/database/app_database.dart';
import 'package:aura_budget/features/budget/providers/budget_providers.dart';

Future<AppDatabase> _pump(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final db = AppDatabase(NativeDatabase.memory());
  await tester.pumpWidget(ProviderScope(
    overrides: [databaseProvider.overrideWithValue(db)],
    child: const AuraBudgetApp(),
  ));
  await tester.pumpAndSettle();
  return db;
}

Future<void> _teardown(WidgetTester tester, AppDatabase db) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(milliseconds: 50));
  await db.close();
}

void main() {
  for (final entry in {
    'iPhone 375x812': const Size(375, 812),
    'Android 412x915': const Size(412, 915),
  }.entries) {
    testWidgets('mobile layout on ${entry.key}', (tester) async {
      final db = await _pump(tester, entry.value);
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byType(FloatingActionButton), findsOneWidget);

      for (final label in ['Budget', 'Goals', 'Debt', 'Dashboard']) {
        await tester.tap(find.descendant(
            of: find.byType(NavigationBar), matching: find.text(label)));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      await _teardown(tester, db);
    });
  }

  testWidgets('desktop layout uses extended rail', (tester) async {
    final db = await _pump(tester, const Size(1400, 900));
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(tester.widget<NavigationRail>(find.byType(NavigationRail)).extended,
        isTrue);
    expect(find.byType(NavigationBar), findsNothing);
    await _teardown(tester, db);
  });

  testWidgets('adds an expense via modal and shows it in budget', (tester) async {
    final db = await _pump(tester, const Size(1000, 900));
    await tester.tap(find.descendant(
        of: find.byType(NavigationRail),
        matching: find.byIcon(Icons.account_balance_wallet_outlined)));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Title'), 'Milk');
    await tester.enterText(find.widgetWithText(TextFormField, 'Amount'), '12.50');
    await tester.tap(find.byType(DropdownButtonFormField<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Food & Groceries').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Milk'), findsOneWidget);
    expect(find.textContaining(r'$12.50'), findsWidgets);
    await _teardown(tester, db);
  });

  test('database seeds default categories', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final cats = await db.select(db.categories).get();
    expect(cats.map((c) => c.name), contains('Healthcare'));
    expect(cats.length, 7);
    await db.close();
  });
}

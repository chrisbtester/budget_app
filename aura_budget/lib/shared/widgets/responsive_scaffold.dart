import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../features/budget/presentation/widgets/add_transaction_modal.dart';
import 'month_selector.dart';

const _destinations = [
  (Icons.dashboard_outlined, Icons.dashboard, 'Dashboard'),
  (Icons.account_balance_wallet_outlined, Icons.account_balance_wallet, 'Budget'),
  (Icons.savings_outlined, Icons.savings, 'Goals'),
  (Icons.credit_card_outlined, Icons.credit_card, 'Debt'),
];

class ResponsiveScaffold extends StatelessWidget {
  final StatefulNavigationShell shell;
  const ResponsiveScaffold({super.key, required this.shell});

  void _go(int i) =>
      shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyN, control: true): () =>
            showAddTransactionModal(context),
        const SingleActivator(LogicalKeyboardKey.keyN, meta: true): () =>
            showAddTransactionModal(context),
      },
      child: Focus(
        autofocus: true,
        child: LayoutBuilder(builder: (context, c) {
          final isMobile = c.maxWidth < AppConstants.mobileBreakpoint;
          final extended = c.maxWidth >= AppConstants.wideBreakpoint;
          final body = Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
              child: shell,
            ),
          );

          if (isMobile) {
            return Scaffold(
              body: SafeArea(child: body),
              floatingActionButton: FloatingActionButton(
                tooltip: 'Add expense (Ctrl+N)',
                onPressed: () => showAddTransactionModal(context),
                child: const Icon(Icons.add),
              ),
              bottomNavigationBar: NavigationBar(
                selectedIndex: shell.currentIndex,
                onDestinationSelected: _go,
                destinations: [
                  for (final d in _destinations)
                    NavigationDestination(
                        icon: Icon(d.$1), selectedIcon: Icon(d.$2), label: d.$3),
                ],
              ),
            );
          }
          return Scaffold(
            body: SafeArea(
              child: Row(children: [
                NavigationRail(
                  extended: extended,
                  selectedIndex: shell.currentIndex,
                  onDestinationSelected: _go,
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: FloatingActionButton.extended(
                      onPressed: () => showAddTransactionModal(context),
                      icon: const Icon(Icons.add),
                      label: extended
                          ? const Text('Add expense')
                          : const Text('Add'),
                      tooltip: 'Add expense (Ctrl+N)',
                    ),
                  ),
                  destinations: [
                    for (final d in _destinations)
                      NavigationRailDestination(
                          icon: Icon(d.$1),
                          selectedIcon: Icon(d.$2),
                          label: Text(d.$3)),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: body),
              ]),
            ),
          );
        }),
      ),
    );
  }
}

/// Header used on screens that depend on the selected month.
class MonthHeader extends StatelessWidget {
  final String title;
  const MonthHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineMedium),
            const MonthSelector(),
          ],
        ),
      );
}

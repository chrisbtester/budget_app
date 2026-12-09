import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'features/budget/presentation/budget_screen.dart';
import 'features/dashboard/presentation/dashboard_screen.dart';
import 'features/debt/presentation/debt_screen.dart';
import 'features/goals/presentation/goals_screen.dart';
import 'shared/widgets/responsive_scaffold.dart';

final appRouter = GoRouter(
  initialLocation: '/dashboard',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => ResponsiveScaffold(shell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/dashboard', builder: (_, _) => const DashboardScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/budget', builder: (_, _) => const BudgetScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/goals', builder: (_, _) => const GoalsScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/debt', builder: (_, _) => const DebtScreen()),
        ]),
      ],
    ),
  ],
);

class AuraBudgetApp extends StatelessWidget {
  final GoRouter? router;
  const AuraBudgetApp({super.key, this.router});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        title: AppConstants.appName,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        routerConfig: router ?? appRouter,
      );
}

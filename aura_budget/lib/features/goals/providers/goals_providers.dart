import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../budget/providers/budget_providers.dart';

final goalsProvider = StreamProvider<List<FinancialGoal>>(
    (ref) => ref.watch(databaseProvider).watchGoals());

import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/utils/currency_formatter.dart';

Color progressColor(double ratio, ColorScheme scheme) {
  if (ratio > 1) return Colors.red;
  if (ratio >= AppConstants.warnThreshold) return Colors.amber.shade700;
  return scheme.primary;
}

class CategoryProgressTile extends StatelessWidget {
  final CategoryBudgetStatus status;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onEditLimit;
  const CategoryProgressTile({
    super.key,
    required this.status,
    required this.selected,
    required this.onTap,
    required this.onEditLimit,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ratio = status.allocatedCents <= 0
        ? (status.spentCents > 0 ? 2.0 : 0.0)
        : status.spentCents / status.allocatedCents;
    final cat = status.category;
    return ListTile(
      selected: selected,
      selectedTileColor: scheme.secondaryContainer.withValues(alpha: 0.5),
      hoverColor: scheme.primary.withValues(alpha: 0.06),
      onTap: onTap,
      leading: CircleAvatar(
        backgroundColor: Color(cat.colorHex).withValues(alpha: 0.2),
        child: Icon(Icons.circle, color: Color(cat.colorHex), size: 14),
      ),
      title: Text(cat.name),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          LinearProgressIndicator(
            value: ratio.clamp(0.0, 1.0),
            color: progressColor(ratio, scheme),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 4),
          Text(
              '${formatCents(status.spentCents)} / ${formatCents(status.allocatedCents)}'),
        ]),
      ),
      trailing: IconButton(
        tooltip: 'Edit limit for this month',
        icon: const Icon(Icons.edit_outlined),
        onPressed: onEditLimit,
      ),
    );
  }
}

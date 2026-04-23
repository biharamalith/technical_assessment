import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../models/category.dart';

/// A small colored chip that displays the category icon and label.
/// Reused inside [TransactionCard] and [TransactionDetailScreen].
class CategoryChip extends StatelessWidget {
  final TransactionCategory category;
  final bool compact;

  const CategoryChip({
    super.key,
    required this.category,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: category.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: category.color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(category.icon, size: compact ? 12 : 14, color: category.color),
          const SizedBox(width: 4),
          Text(
            category.label,
            style: TextStyle(
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.w600,
              color: category.color,
            ),
          ),
        ],
      ),
    );
  }
}

/// A badge showing the transaction type: Expense (red) or Income (green).
class TransactionTypeBadge extends StatelessWidget {
  final TransactionType type;

  const TransactionTypeBadge({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final isExpense = type == TransactionType.expense;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: (isExpense ? Colors.red : Colors.green).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        isExpense ? 'Expense' : 'Income',
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: isExpense ? Colors.red.shade700 : Colors.green.shade700,
        ),
      ),
    );
  }
}

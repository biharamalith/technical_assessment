import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';
import '../models/category.dart';
import 'category_chip.dart';

/// A list-item card displaying a single [Transaction].
/// Tapping navigates to the detail screen (handled by the parent ListView).
class TransactionCard extends StatelessWidget {
  final Transaction transaction;
  final VoidCallback onTap;

  const TransactionCard({
    super.key,
    required this.transaction,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tx = transaction;
    final isExpense = tx.type == TransactionType.expense;
    final amountColor = isExpense ? Colors.red.shade700 : Colors.green.shade700;
    final amountSign = isExpense ? '-' : '+';
    final formattedAmount =
        NumberFormat('#,##0.00').format(tx.amount);
    final formattedDate =
        DateFormat('dd MMM yyyy  •  HH:mm').format(tx.dateTime);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Category icon circle
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: tx.category.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  tx.category.icon,
                  color: tx.category.color,
                  size: 24,
                ),
              ),
              const SizedBox(width: 14),

              // Merchant + metadata
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tx.merchant,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formattedDate,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    CategoryChip(category: tx.category, compact: true),
                  ],
                ),
              ),
              const SizedBox(width: 10),

              // Amount
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$amountSign LKR $formattedAmount',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: amountColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  TransactionTypeBadge(type: tx.type),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

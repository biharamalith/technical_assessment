import 'package:flutter/material.dart';

enum TransactionCategory {
  transport,
  groceries,
  fuel,
  food,
  utilities,
  shopping,
  income,
  other,
}

extension TransactionCategoryExtension on TransactionCategory {
  String get label {
    switch (this) {
      case TransactionCategory.transport:
        return 'Transport';
      case TransactionCategory.groceries:
        return 'Groceries';
      case TransactionCategory.fuel:
        return 'Fuel';
      case TransactionCategory.food:
        return 'Food & Dining';
      case TransactionCategory.utilities:
        return 'Utilities';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.income:
        return 'Income';
      case TransactionCategory.other:
        return 'Other';
    }
  }

  IconData get icon {
    switch (this) {
      case TransactionCategory.transport:
        return Icons.directions_car;
      case TransactionCategory.groceries:
        return Icons.local_grocery_store;
      case TransactionCategory.fuel:
        return Icons.local_gas_station;
      case TransactionCategory.food:
        return Icons.restaurant;
      case TransactionCategory.utilities:
        return Icons.bolt;
      case TransactionCategory.shopping:
        return Icons.shopping_bag;
      case TransactionCategory.income:
        return Icons.account_balance_wallet;
      case TransactionCategory.other:
        return Icons.category;
    }
  }

  Color get color {
    switch (this) {
      case TransactionCategory.transport:
        return const Color(0xFF5C6BC0); // indigo
      case TransactionCategory.groceries:
        return const Color(0xFF66BB6A); // green
      case TransactionCategory.fuel:
        return const Color(0xFFEF5350); // red
      case TransactionCategory.food:
        return const Color(0xFFFF7043); // deep orange
      case TransactionCategory.utilities:
        return const Color(0xFFFFCA28); // amber
      case TransactionCategory.shopping:
        return const Color(0xFFAB47BC); // purple
      case TransactionCategory.income:
        return const Color(0xFF26A69A); // teal
      case TransactionCategory.other:
        return const Color(0xFF78909C); // blue grey
    }
  }
}

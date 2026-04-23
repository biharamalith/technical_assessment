import 'category.dart';

enum TransactionType { expense, income }

class Transaction {
  final String id;
  final double amount;
  final TransactionType type;
  final String merchant;
  final String accountRef;
  final DateTime dateTime;
  final TransactionCategory category;
  final String rawSms;

  const Transaction({
    required this.id,
    required this.amount,
    required this.type,
    required this.merchant,
    required this.accountRef,
    required this.dateTime,
    required this.category,
    required this.rawSms,
  });

  /// Returns a new [Transaction] with the specified fields replaced.
  Transaction copyWith({
    String? id,
    double? amount,
    TransactionType? type,
    String? merchant,
    String? accountRef,
    DateTime? dateTime,
    TransactionCategory? category,
    String? rawSms,
  }) {
    return Transaction(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      merchant: merchant ?? this.merchant,
      accountRef: accountRef ?? this.accountRef,
      dateTime: dateTime ?? this.dateTime,
      category: category ?? this.category,
      rawSms: rawSms ?? this.rawSms,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Transaction &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

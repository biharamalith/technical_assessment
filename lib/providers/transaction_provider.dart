import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/transaction.dart';
import '../models/category.dart';
import '../parsers/sms_parser.dart';



const _sampleSmsMessages = [
  // --- Provided samples ---
  'LKR 150.00 debited from AC **1111 via POS at KOTTAWA INTERCHANGE 10500302 28/03/2026 14:19:13 To Inq Call 0112303050 Get protected - Do not Share OTP',
  'LKR 1,692.00 debited from AC **1114 via POS at KEELLS SUPER - KOTTAWA 10402483 25/03/2026 17:46:49 To Inq Call 0112303050 Get protected - Do not Share OTP',
  'LKR 5,970.00 debited from AC **1114 via POS at P AND B FUEL MART 10000759 25/03/2026 18:58:40 To Inq Call 0112303050 Get protected - Do not Share OTP',

  
  'LKR 45,000.00 credited to AC **1111 Salary transfer from ABC COMPANY PVT LTD on 25/03/2026 09:00:00 Ref: SAL20260325',
  'LKR 850.00 debited from AC **1111 via POS at CARGILLS FOOD CITY - NUGEGODA 20301124 24/03/2026 11:30:22 To Inq Call 0112303050 Get protected - Do not Share OTP',
  'LKR 2,200.00 debited from AC **1114 via POS at PIZZA HUT - COLOMBO 7 33901827 23/03/2026 19:45:00 To Inq Call 0112303050 Get protected - Do not Share OTP',
  'LKR 3,500.00 debited from AC **1111 via POS at DARAZ ONLINE SHOPPING 55012390 22/03/2026 14:00:10 To Inq Call 0112303050 Get protected - Do not Share OTP',
  'LKR 1,200.00 debited from AC **1114 via POS at DIALOG AXIATA PLC 10700192 21/03/2026 08:11:45 To Inq Call 0112303050 Get protected - Do not Share OTP',
];



class TransactionNotifier extends StateNotifier<List<Transaction>> {
  TransactionNotifier() : super([]) {
    _loadSampleTransactions();
  }

  /// Parses all sample SMS messages and loads them as initial state.
  void _loadSampleTransactions() {
    state = SmsParser.parseAll(_sampleSmsMessages);
  }

  /// Updates the category of a transaction identified by [id].
  /// Triggers a full state rebuild so all listening widgets update immediately.
  void updateCategory(String id, TransactionCategory newCategory) {
    state = [
      for (final tx in state)
        if (tx.id == id) tx.copyWith(category: newCategory) else tx,
    ];
  }
}

// ---------------------------------------------------------------------------
// Providers
// ---------------------------------------------------------------------------

/// The primary provider for the list of parsed transactions.
final transactionProvider =
    StateNotifierProvider<TransactionNotifier, List<Transaction>>(
  (ref) => TransactionNotifier(),
);

/// Derived provider: total expense amount across all transactions.
final totalExpenseProvider = Provider<double>((ref) {
  final transactions = ref.watch(transactionProvider);
  return transactions
      .where((tx) => tx.type == TransactionType.expense)
      .fold(0.0, (sum, tx) => sum + tx.amount);
});

/// Derived provider: total income amount across all transactions.
final totalIncomeProvider = Provider<double>((ref) {
  final transactions = ref.watch(transactionProvider);
  return transactions
      .where((tx) => tx.type == TransactionType.income)
      .fold(0.0, (sum, tx) => sum + tx.amount);
});

import '../models/transaction.dart';
import '../models/category.dart';

/// Pure Dart SMS parsing service.
/// Contains zero Flutter or UI imports — all logic is independently testable.
class SmsParser {
  // ---------------------------------------------------------------------------
  // Regex patterns
  // ---------------------------------------------------------------------------

  static final RegExp _amountPattern = RegExp(
    r'LKR\s*([\d,]+\.\d{2})',
    caseSensitive: false,
  );

  static final RegExp _creditPattern = RegExp(
    r'\bcredited\b',
    caseSensitive: false,
  );

  static final RegExp _accountPattern = RegExp(
    r'AC\s*(\*{1,4}\d+)',
    caseSensitive: false,
  );

  /// Matches "via POS at MERCHANT_NAME 6+digit_ref"
  static final RegExp _merchantPosPattern = RegExp(
    r'via\s+POS\s+at\s+(.+?)\s+\d{6,}',
    caseSensitive: false,
  );

  /// Fallback: "to/from NAME" for non-POS messages
  static final RegExp _merchantFallbackPattern = RegExp(
    r'(?:to|from)\s+([A-Za-z][A-Za-z\s&\-]+?)(?:\s+on|\s+at|\s+dated|[\.,]|$)',
    caseSensitive: false,
  );

  static final RegExp _dateTimePattern = RegExp(
    r'(\d{2}/\d{2}/\d{4})\s+(\d{2}:\d{2}:\d{2})',
  );

  // ---------------------------------------------------------------------------
  // Public API
  // ---------------------------------------------------------------------------

  /// Parses a single raw SMS string into a [Transaction].
  /// Returns `null` when the message cannot be identified as a financial
  /// transaction (i.e., no LKR amount found).
  static Transaction? parse(String sms, {String? id}) {
    final amount = _extractAmount(sms);
    if (amount == null) return null;

    final type = _extractType(sms);
    final accountRef = _extractAccountRef(sms);
    final merchant = _extractMerchant(sms);
    final dateTime = _extractDateTime(sms);
    final category = categorize(merchant, type);

    return Transaction(
      id: id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      amount: amount,
      type: type,
      merchant: merchant,
      accountRef: accountRef,
      dateTime: dateTime,
      category: category,
      rawSms: sms,
    );
  }

  /// Parses a list of raw SMS strings, dropping any that cannot be parsed.
  static List<Transaction> parseAll(List<String> messages) {
    final results = <Transaction>[];
    for (var i = 0; i < messages.length; i++) {
      final tx = parse(messages[i], id: 'tx_$i');
      if (tx != null) results.add(tx);
    }
    return results;
  }

  // ---------------------------------------------------------------------------
  // Auto-categorization (public so it can be called independently)
  // ---------------------------------------------------------------------------

  /// Returns the best-fit [TransactionCategory] for a given merchant name
  /// and transaction type, using keyword matching.
  static TransactionCategory categorize(String merchant, TransactionType type) {
    if (type == TransactionType.income) return TransactionCategory.income;

    final upper = merchant.toUpperCase();

    if (_matchesAny(upper, [
      'FUEL', 'PETROL', 'PETROLEUM', 'SHELL', 'CEYPETCO', 'LAUGFS',
      'CALTEX', 'LANKA IOC', 'FUEL MART',
    ])) {
      return TransactionCategory.fuel;
    }

    if (_matchesAny(upper, [
      'INTERCHANGE', 'HIGHWAY', 'TOLL', 'UBER', 'PICKME', 'PICK ME',
      'TAXI', 'BUS', 'RAILWAY', 'AIRPORT',
    ])) {
      return TransactionCategory.transport;
    }

    if (_matchesAny(upper, [
      'KEELLS', 'CARGILLS', 'SUPERMARKET', 'SUPER', 'ARPICO',
      'SATHOSA', 'MARKET', 'GROCERY',
    ])) {
      return TransactionCategory.groceries;
    }

    if (_matchesAny(upper, [
      'RESTAURANT', 'BURGER', 'PIZZA', 'KFC', 'CAFE', 'COFFEE',
      'BAKERY', 'FOOD', 'CHICKEN', 'GRILLS', 'DINE',
    ])) {
      return TransactionCategory.food;
    }

    if (_matchesAny(upper, [
      'CEB', 'WATER', 'ELECTRICITY', 'SLT', 'DIALOG', 'MOBITEL',
      'HUTCH', 'AIRTEL', 'UTILITY', 'BILL',
    ])) {
      return TransactionCategory.utilities;
    }

    if (_matchesAny(upper, [
      'SHOP', 'STORE', 'FASHION', 'CLOTH', 'WEAR', 'BOOK',
      'AMAZON', 'DARAZ', 'MART',
    ])) {
      return TransactionCategory.shopping;
    }

    return TransactionCategory.other;
  }

  // ---------------------------------------------------------------------------
  // Private extraction helpers
  // ---------------------------------------------------------------------------

  static double? _extractAmount(String sms) {
    final match = _amountPattern.firstMatch(sms);
    if (match == null) return null;
    final raw = match.group(1)!.replaceAll(',', '');
    return double.tryParse(raw);
  }

  static TransactionType _extractType(String sms) {
    if (_creditPattern.hasMatch(sms)) return TransactionType.income;
    return TransactionType.expense;
  }

  static String _extractAccountRef(String sms) {
    final match = _accountPattern.firstMatch(sms);
    return match?.group(1) ?? 'Unknown';
  }

  static String _extractMerchant(String sms) {
    final posMatch = _merchantPosPattern.firstMatch(sms);
    if (posMatch != null) return _cleanMerchant(posMatch.group(1)!);

    final fallbackMatch = _merchantFallbackPattern.firstMatch(sms);
    if (fallbackMatch != null) return _cleanMerchant(fallbackMatch.group(1)!);

    return 'Unknown Merchant';
  }

  static String _cleanMerchant(String raw) {
    var cleaned = raw.trim();
    // Remove trailing numeric codes
    cleaned = cleaned.replaceAll(RegExp(r'\s+\d+\s*$'), '').trim();
    // Title-case every word
    return cleaned
        .split(RegExp(r'\s+'))
        .map((w) => w.isEmpty
            ? w
            : w[0].toUpperCase() + w.substring(1).toLowerCase())
        .join(' ');
  }

  static DateTime _extractDateTime(String sms) {
    final match = _dateTimePattern.firstMatch(sms);
    if (match == null) return DateTime.now();

    final d = match.group(1)!.split('/');
    final t = match.group(2)!.split(':');

    return DateTime(
      int.parse(d[2]), // year
      int.parse(d[1]), // month
      int.parse(d[0]), // day
      int.parse(t[0]),
      int.parse(t[1]),
      int.parse(t[2]),
    );
  }

  static bool _matchesAny(String text, List<String> keywords) =>
      keywords.any((kw) => text.contains(kw));
}

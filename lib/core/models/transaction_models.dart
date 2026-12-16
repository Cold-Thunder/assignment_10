// features/sales_expense/models/transaction_models.dart
enum TransactionType { income, expense }

enum PaymentMethod { cash, bank, mobileBanking }

extension PaymentMethodX on PaymentMethod {
  /// Matches the values documented on LocalSales.paymentMethod.
  String get dbValue => switch (this) {
        PaymentMethod.cash => 'cash',
        PaymentMethod.bank => 'bank',
        PaymentMethod.mobileBanking => 'mobile_banking',
      };
}

class SaveTransactionParams {
  const SaveTransactionParams({
    required this.type,
    required this.amount,
    required this.category,
    required this.date,
    required this.paymentMethod,
    this.note,
    this.productId,
    this.productName,
    this.quantity,
  });

  final TransactionType type;
  final double amount;
  final String category;
  final DateTime date;
  final PaymentMethod paymentMethod;
  final String? note;

  /// Only used when type is income and category is "Sales".
  final String? productId;
  final String? productName;
  final double? quantity;

  bool get isSale =>
      type == TransactionType.income && category.toLowerCase() == 'sales';
}
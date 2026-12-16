enum DuePartyType {
  customer,
  supplier,
}

enum DueTransactionType {
  dueIncreased,
  payment,
}


class LocalDueTransactionModel {
  final String id;
  final String shopId;
  final String partyId;
  final String partyType;
  final String transactionType;
  final double amount;
  final String? note;
  final String? referenceId;
  final DateTime createdAt;

  const LocalDueTransactionModel({
    required this.id,
    required this.shopId,
    required this.partyId,
    required this.partyType,
    required this.transactionType,
    required this.amount,
    this.note,
    this.referenceId,
    required this.createdAt,
  });

  factory LocalDueTransactionModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return LocalDueTransactionModel(
      id: json['id'] as String,
      shopId: json['shopId'] as String,
      partyId: json['partyId'] as String,
      partyType: json['partyType'] as String,
      transactionType: json['transactionType'] as String,
      amount: (json['amount'] as num).toDouble(),
      note: json['note'] as String?,
      referenceId: json['referenceId'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'shopId': shopId,
      'partyId': partyId,
      'partyType': partyType,
      'transactionType': transactionType,
      'amount': amount,
      'note': note,
      'referenceId': referenceId,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
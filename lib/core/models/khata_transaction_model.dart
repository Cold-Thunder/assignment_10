enum KhataType { income, expense }



class KhataTransaction {
  final String id;
  final String title;
  final String description;
  final double amount;
  final DateTime date;
  final KhataType type;

  const KhataTransaction({
    required this.id,
    required this.title,
    this.description = '',
    required this.amount,
    required this.date,
    required this.type,
  });
}
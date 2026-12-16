class ReportTransaction {
  final DateTime date;
  final double amount;
  final ReportType type;

  const ReportTransaction({
    required this.date,
    required this.amount,
    required this.type,
  });
}

enum ReportType { income, expense }
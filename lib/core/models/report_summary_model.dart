class ReportSummaryModel {
  final double salesRevenue;
  final double salesReceived;
  final double salesDue;
  final double otherIncome;
  final double totalIncome;
  final double totalExpense;
  final double netDifference;

  const ReportSummaryModel({
    this.salesRevenue = 0,
    this.salesReceived = 0,
    this.salesDue = 0,
    this.otherIncome = 0,
    this.totalIncome = 0,
    this.totalExpense = 0,
    this.netDifference = 0,
  });
}

enum PartyType { customer, supplier }
class BakiParty {
  final String id;
  final String name;
  final String phone;
  final PartyType type;
  double due;
  final List<BakiEntry> entries;

  BakiParty({
    required this.id,
    required this.name,
    required this.phone,
    required this.type,
    required this.due,
    List<BakiEntry> entries = const [],
  }) : entries = List.of(entries);
}

class BakiEntry {
  final String title;
  final double amount;
  final DateTime date;
  final bool isPayment;
  final String note;

  const BakiEntry({
    required this.title,
    required this.amount,
    required this.date,
    required this.isPayment,
    this.note = '',
  });
}
class Expense {
  final String id;
  final DateTime date;
  final double amount;
  final String categoryId;
  final String? note;

  Expense({
    required this.id,
    required this.date,
    required this.amount,
    required this.categoryId,
    this.note,
  });
}

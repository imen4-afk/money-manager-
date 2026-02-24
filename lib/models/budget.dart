import 'category.dart';

class BudgetPeriod {
  final String id;
  final DateTime startDate;
  final DateTime endDate;
  final double totalAmount;
  final List<Category> categories;

  BudgetPeriod({
    required this.id,
    required this.startDate,
    required this.endDate,
    required this.totalAmount,
    required this.categories,
  });
}

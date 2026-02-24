import '../models/expense.dart';

class ExpenseService {
  final List<Expense> _expenses = [];

  void addExpense(Expense e) {
    _expenses.add(e);
  }

  List<Expense> getExpensesByCategory(String categoryId) {
    return _expenses.where((e) => e.categoryId == categoryId).toList();
  }

  double totalSpent() {
    return _expenses.fold(0.0, (sum, e) => sum + e.amount);
  }
}

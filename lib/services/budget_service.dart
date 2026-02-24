import '../models/budget.dart';
import '../models/expense.dart';

class BudgetService {
  double allocatedForCategory(BudgetPeriod budget, String categoryId) {
    final category = budget.categories.firstWhere((c) => c.id == categoryId);
    return budget.totalAmount * category.percent;
  }

  double spentForCategory(List<Expense> expenses, String categoryId) {
    return expenses
        .where((e) => e.categoryId == categoryId)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  bool isOverLimit(BudgetPeriod budget, List<Expense> expenses, String categoryId) {
    final allocated = allocatedForCategory(budget, categoryId);
    final spent = spentForCategory(expenses, categoryId);
    return spent >= allocated;
  }
}

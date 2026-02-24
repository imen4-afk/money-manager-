class CategoryData {
  final String name;
  final double percentage;
  final double spent;

  CategoryData(this.name, this.percentage, {this.spent = 0});

  double progress(double totalBudget) {
    final allocated = percentage * totalBudget;
    if (allocated == 0) return 0;
    return spent / allocated;
  }

  bool isOverspent(double totalBudget) {
    final allocated = percentage * totalBudget;
    return spent > allocated;
  }
}

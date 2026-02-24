import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

class BudgetSetupScreen extends StatefulWidget {
  const BudgetSetupScreen({super.key});

  @override
  State<BudgetSetupScreen> createState() => _BudgetSetupScreenState();
}

class _BudgetSetupScreenState extends State<BudgetSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _budgetController = TextEditingController();

  final List<String> categories = [
    'Food',
    'Transport',
    'Entertainment',
    'Healthcare',
    'Savings',
  ];

  Map<String, double> allocations = {
    'Food': 0.3,
    'Transport': 0.2,
    'Entertainment': 0.2,
    'Healthcare': 0.2,
    'Savings': 0.1,
  };

  void updateAllocation(String changedCategory, double newValue) {
    allocations[changedCategory] = newValue;

    double total = allocations.values.reduce((a, b) => a + b);
    if (total == 0) return;

    // Normalize all values to keep total at 1.0 (100%)
    allocations.updateAll((key, value) => value / total);
    setState(() {});
  }

  void resetBudget() {
    // Reset budget field
    _budgetController.clear();

    // Reset allocations equally
    double equalShare = 1.0 / categories.length;
    allocations.updateAll((key, value) => equalShare);

    // Clear Hive storage
    final box = Hive.box('budgetBox');
    box.put('totalBudget', 0.0);
    for (var cat in categories) {
      box.put(cat.toLowerCase(), equalShare);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Budget reset!')),
    );

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    final box = Hive.box('budgetBox');
    final budget = box.get('totalBudget', defaultValue: 0.0);
    _budgetController.text = budget.toString();

    for (var cat in categories) {
      final percent = box.get(cat.toLowerCase(), defaultValue: 0.0);
      allocations[cat] = percent;
    }
  }

  IconData _iconForCategory(String name) {
    switch (name) {
      case 'Food':
        return Icons.fastfood;
      case 'Transport':
        return Icons.directions_car;
      case 'Entertainment':
        return Icons.movie;
      case 'Healthcare':
        return Icons.local_hospital;
      case 'Savings':
        return Icons.savings;
      default:
        return Icons.category;
    }
  }

  Color _colorForCategory(String name) {
    switch (name) {
      case 'Food':
        return Colors.orange;
      case 'Transport':
        return Colors.blue;
      case 'Entertainment':
        return Colors.purple;
      case 'Healthcare':
        return Colors.green;
      case 'Savings':
        return Colors.pink;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Budget Setup',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.deepPurple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 6,
        shadowColor: Colors.black54,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextFormField(
                    controller: _budgetController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Total Budget',
                      prefixIcon: Icon(Icons.account_balance_wallet, color: Colors.indigo),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter a budget amount';
                      if (double.tryParse(value) == null) return 'Enter a valid number';
                      return null;
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),

              ...categories.map((cat) => Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(_iconForCategory(cat), color: _colorForCategory(cat)),
                              const SizedBox(width: 8),
                              Text(
                                '$cat: ${(allocations[cat]! * 100).toStringAsFixed(0)}%',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: _colorForCategory(cat),
                                ),
                              ),
                            ],
                          ),
                          Slider(
                            value: allocations[cat]!,
                            min: 0,
                            max: 1,
                            divisions: 100,
                            label: '${(allocations[cat]! * 100).toStringAsFixed(0)}%',
                            activeColor: _colorForCategory(cat),
                            onChanged: (value) => updateAllocation(cat, value),
                          ),
                        ],
                      ),
                    ),
                  )),

              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.save, color: Colors.white),
                      label: const Text(
                        'Save Budget',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final box = Hive.box('budgetBox');
                          final budget = double.parse(_budgetController.text);
                          box.put('totalBudget', budget);

                          for (var cat in categories) {
                            box.put(cat.toLowerCase(), allocations[cat]);
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Budget saved!')),
                          );

                          context.goNamed('dashboard');
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.refresh, color: Colors.white),
                      label: const Text(
                        'Reset',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      onPressed: resetBudget,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

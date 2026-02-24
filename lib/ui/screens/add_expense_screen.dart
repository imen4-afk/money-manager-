import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  String selectedCategory = 'Food';
  DateTime selectedDate = DateTime.now();

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(DateTime.now().year, DateTime.now().month - 1),
      lastDate: DateTime(DateTime.now().year, DateTime.now().month + 1),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.indigo, Colors.deepPurple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text('Add Expense'),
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
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Amount',
                      prefixIcon: Icon(Icons.attach_money, color: Colors.indigo),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Enter an amount';
                      if (double.tryParse(value) == null) return 'Enter a valid number';
                      return null;
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: DropdownButtonFormField<String>(
                    value: selectedCategory,
                    items: const [
                      DropdownMenuItem(
                          value: 'Food',
                          child: Row(children: [
                            Icon(Icons.fastfood, color: Colors.orange),
                            SizedBox(width: 8),
                            Text('Food')
                          ])),
                      DropdownMenuItem(
                          value: 'Transport',
                          child: Row(children: [
                            Icon(Icons.directions_car, color: Colors.blue),
                            SizedBox(width: 8),
                            Text('Transport')
                          ])),
                      DropdownMenuItem(
                          value: 'Entertainment',
                          child: Row(children: [
                            Icon(Icons.movie, color: Colors.purple),
                            SizedBox(width: 8),
                            Text('Entertainment')
                          ])),
                      DropdownMenuItem(
                          value: 'Healthcare',
                          child: Row(children: [
                            Icon(Icons.local_hospital, color: Colors.green),
                            SizedBox(width: 8),
                            Text('Healthcare')
                          ])),
                      DropdownMenuItem(
                          value: 'Savings',
                          child: Row(children: [
                            Icon(Icons.savings, color: Colors.pink),
                            SizedBox(width: 8),
                            Text('Savings')
                          ])),
                    ],
                    onChanged: (val) => setState(() => selectedCategory = val!),
                    decoration: const InputDecoration(
                      labelText: 'Category',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: const Icon(Icons.calendar_today, color: Colors.indigo),
                  title: Text(
                    "Date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                  ),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => _pickDate(context),
                    child: const Text("Pick Date"),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.save, color: Colors.white),
                label: const Text(
                  'Save Expense',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final box = Hive.box('budgetBox');
                    final expense = {
                      'category': selectedCategory,
                      'amount': double.parse(_amountController.text),
                      'date': selectedDate.toIso8601String(),
                    };
                    final expenses = box.get('expenses', defaultValue: <Map>[]);
                    expenses.add(expense);
                    box.put('expenses', expenses);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Expense saved!')),
                    );

                    context.goNamed('dashboard');
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

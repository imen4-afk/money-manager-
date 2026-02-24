import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: ValueListenableBuilder(
        valueListenable: Hive.box('budgetBox').listenable(),
        builder: (context, box, _) {
          final totalBudget = box.get('totalBudget', defaultValue: 0.0);
          final expenses = box.get('expenses', defaultValue: <Map>[]);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Total Budget: $totalBudget',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              if (expenses.isEmpty)
                const Center(child: Text('No expenses recorded yet')),

              ...expenses.map((e) {
                final category = e['category'] as String;
                final amount = e['amount'] as double;
                final date = DateTime.parse(e['date'] as String);
                final formatted = "${date.day}/${date.month}/${date.year}";

                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: Icon(Icons.attach_money,
                        color: Colors.indigo.shade400),
                    title: Text('$category - ${amount.toStringAsFixed(2)}'),
                    subtitle: Text(formatted),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

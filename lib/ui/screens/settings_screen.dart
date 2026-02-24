import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('budgetBox');

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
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
        child: ListView(
          children: [
            // Dark Mode toggle card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: SwitchListTile(
                title: const Text(
                  'Dark Mode',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                value: darkMode,
                secondary: const Icon(Icons.brightness_6, color: Colors.indigo),
                onChanged: (val) {
                  setState(() => darkMode = val);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(val
                          ? 'Dark mode enabled'
                          : 'Light mode enabled'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Reset Monthly Budget card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.refresh, color: Colors.deepPurple),
                title: const Text(
                  'Reset Monthly Budget',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Clear all expenses and start fresh'),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    box.put('expenses', <Map>[]);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Monthly budget reset!')),
                    );
                  },
                  child: const Text(
                    "Reset",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // About card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.info, color: Colors.indigo),
                title: const Text(
                  'About',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Student Budget Manager v1.0'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

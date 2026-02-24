import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app/router.dart';

final themeNotifier = ValueNotifier(ThemeMode.light);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('budgetBox');

  // Monthly reset logic
  final box = Hive.box('budgetBox');
  final now = DateTime.now();
  final currentMonth = "${now.year}-${now.month}";
  final savedMonth = box.get('budgetMonth');
  if (savedMonth != currentMonth) {
    box.put('expenses', <Map>[]);
    box.put('budgetMonth', currentMonth);
  }

  runApp(MoneyManagerApp(themeNotifier: themeNotifier));
}

class MoneyManagerApp extends StatelessWidget {
  final ValueNotifier<ThemeMode> themeNotifier;
  const MoneyManagerApp({super.key, required this.themeNotifier});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, mode, _) {
        return MaterialApp.router(
          title: 'Money Manager',
          theme: ThemeData(primarySwatch: Colors.indigo),
          darkTheme: ThemeData.dark(),
          themeMode: mode,
          routerConfig: appRouter, // GoRouter config
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'router.dart';
import 'theme.dart';

class MoneyManagerApp extends StatelessWidget {
  const MoneyManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
    title: 'Money Manager',
    theme: AppTheme.lightTheme,
    darkTheme: AppTheme.darkTheme,
    themeMode: ThemeMode.light, // 👈 force light theme
    routerConfig: appRouter,
    );

  }
}

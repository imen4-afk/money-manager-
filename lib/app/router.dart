
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../ui/screens/dashboard_screen.dart';
import '../ui/screens/history_screen.dart';
import '../ui/screens/budget_setup_screen.dart';
import '../ui/screens/add_expense_screen.dart';
import '../ui/screens/settings_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      name: 'dashboard',
      path: '/',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      name: 'history',
      path: '/history',
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      name: 'setup',
      path: '/setup',
      builder: (context, state) => const BudgetSetupScreen(),
    ),
    GoRoute(
      name: 'addExpense',
      path: '/addExpense',
      builder: (context, state) => const AddExpenseScreen(),
    ),
    GoRoute(
      name: 'settings',
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/dashboard/ui/dashboard_screen.dart';
import '../features/habit_tracker/ui/habit_screen.dart';
import '../features/mood_journal/ui/mood_screen.dart';
import '../features/expense_tracker/ui/expense_screen.dart';
import '../features/pomodoro/ui/pomodoro_screen.dart';
import '../features/settings/ui/settings_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const DashboardScreen()),
    GoRoute(path: '/habits', builder: (context, state) => const HabitScreen()),
    GoRoute(path: '/mood', builder: (context, state) => const MoodScreen()),
    GoRoute(path: '/expenses', builder: (context, state) => const ExpenseScreen()),
    GoRoute(path: '/pomodoro', builder: (context, state) => const PomodoroScreen()),
    GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
  ],
);

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'routing/app_router.dart';
import 'core/theme/theme.dart';
import 'features/habit_tracker/model/habit.dart';
import '../features/mood_journal/model/mood_entry.dart';
import '../features/expense_tracker/model/expense.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Initialize Hive
  await Hive.initFlutter();

  // ✅ Register the Habit Adapter
  Hive.registerAdapter(HabitAdapter());

  // ✅ Open the 'habits' box
  await Hive.openBox<Habit>('habits');

  Hive.registerAdapter(MoodEntryAdapter());
  await Hive.openBox<MoodEntry>('moods');

  Hive.registerAdapter(ExpenseAdapter());
  await Hive.openBox<Expense>('expenses');



  runApp(const ProviderScope(child: LifeTrackApp()));
}

class LifeTrackApp extends ConsumerWidget {
  const LifeTrackApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'LifeTrack',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      routerConfig: appRouter,
    );
  }
}

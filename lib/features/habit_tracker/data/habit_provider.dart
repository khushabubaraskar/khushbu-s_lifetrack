import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../model/habit.dart';

final habitBoxProvider = Provider<Box<Habit>>((ref) {
  return Hive.box<Habit>('habits');
});

final habitListProvider = StateNotifierProvider<HabitListNotifier, List<Habit>>((ref) {
  final box = ref.watch(habitBoxProvider);
  return HabitListNotifier(box);
});

class HabitListNotifier extends StateNotifier<List<Habit>> {
  final Box<Habit> box;

  HabitListNotifier(this.box) : super(box.values.toList());

  void addHabit(Habit habit) {
    box.add(habit);
    state = box.values.toList();
  }

  void toggleCompletion(Habit habit) {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);

    if (habit.completedDates.any((d) => _isSameDate(d, todayDate))) {
      habit.completedDates.removeWhere((d) => _isSameDate(d, todayDate));
    } else {
      habit.completedDates.add(todayDate);
    }
    habit.save();
    state = box.values.toList();
  }

  void deleteHabit(Habit habit) {
    habit.delete();
    state = box.values.toList();
  }

  bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/habit_provider.dart';
import '../model/habit.dart';

class HabitScreen extends ConsumerWidget {
  const HabitScreen({super.key});

  String _formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/"
        "${date.month.toString().padLeft(2, '0')}/"
        "${date.year}";
  }

  int _calculateStreak(Habit habit) {
    final now = DateTime.now();
    int streak = 0;

    for (int i = 0; i < habit.completedDates.length; i++) {
      final date = now.subtract(Duration(days: i));
      if (habit.completedDates.any((d) =>
      d.year == date.year && d.month == date.month && d.day == date.day)) {
        streak++;
      } else {
        break;
      }
    }

    return streak;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitListProvider);

    final completedToday = habits.where((habit) {
      return habit.completedDates.any((d) =>
      d.year == DateTime.now().year &&
          d.month == DateTime.now().month &&
          d.day == DateTime.now().day);
    }).length;

    final total = habits.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("Habit Tracker"),
        //centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: habits.isEmpty
          ? _buildEmptyState()
          : Column(
        children: [
          if (total > 0) _buildSummary(completedToday, total),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: habits.length,
              itemBuilder: (context, index) {
                final habit = habits[index];
                final isDoneToday = habit.completedDates.any((d) =>
                d.year == DateTime.now().year &&
                    d.month == DateTime.now().month &&
                    d.day == DateTime.now().day);
                final streak = _calculateStreak(habit);

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: isDoneToday
                        ? Colors.green.shade50
                        : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    leading: CircleAvatar(
                      radius: 22,
                      backgroundColor: isDoneToday
                          ? Colors.green
                          : Colors.grey.shade300,
                      child: Icon(
                        isDoneToday
                            ? Icons.check
                            : Icons.radio_button_unchecked,
                        color: isDoneToday ? Colors.white : Colors.black54,
                      ),
                    ),
                    title: Text(
                      habit.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Created on: ${_formatDate(habit.createdAt)}",
                          style: const TextStyle(fontSize: 14),
                        ),
                        if (streak > 0) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Text("🔥",
                                  style: TextStyle(fontSize: 16)),
                              const SizedBox(width: 4),
                              Text(
                                "Streak: $streak day${streak > 1 ? 's' : ''}",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.orange.shade700,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ]
                      ],
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'delete') {
                          ref
                              .read(habitListProvider.notifier)
                              .deleteHabit(habit);
                        }
                      },
                      itemBuilder: (BuildContext context) {
                        return [
                          const PopupMenuItem<String>(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(Icons.delete, color: Colors.red),
                                SizedBox(width: 8),
                                Text("Delete"),
                              ],
                            ),
                          ),
                        ];
                      },
                    ),
                    onTap: () {
                      ref
                          .read(habitListProvider.notifier)
                          .toggleCompletion(habit);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddHabitDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text("Add Habit"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildSummary(int completed, int total) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.lightBlue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.insights, color: Colors.blue),
          const SizedBox(width: 12),
          Text(
            "$completed of $total habits completed today!",
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.hourglass_empty, size: 64, color: Colors.grey),
          const SizedBox(height: 12),
          const Text(
            "No habits yet!",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(
            "Tap the + button to add your first habit.",
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }

  void _showAddHabitDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "New Habit",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  hintText: "Enter habit name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (controller.text.trim().isNotEmpty) {
                        final newHabit = Habit(
                          title: controller.text.trim(),
                          createdAt: DateTime.now(),
                        );
                        ref
                            .read(habitListProvider.notifier)
                            .addHabit(newHabit);
                        Navigator.pop(ctx);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("Add"),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

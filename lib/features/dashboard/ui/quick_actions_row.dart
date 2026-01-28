import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class QuickActionsRow extends StatelessWidget {
  const QuickActionsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final style = ElevatedButton.styleFrom(
      backgroundColor: Colors.teal.shade50,
      foregroundColor: Colors.teal.shade800,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          ElevatedButton.icon(
            onPressed: () => context.push('/habits'),
            icon: const Icon(Icons.check),
            label: const Text("Add Habit"),
            style: style,
          ),
          ElevatedButton.icon(
            onPressed: () => context.push('/mood'),
            icon: const Icon(Icons.emoji_emotions),
            label: const Text("Log Mood"),
            style: style,
          ),
          ElevatedButton.icon(
            onPressed: () => context.push('/expenses'),
            icon: const Icon(Icons.attach_money),
            label: const Text("Add Expense"),
            style: style,
          ),
          ElevatedButton.icon(
            onPressed: () => context.push('/pomodoro'),
            icon: const Icon(Icons.timer),
            label: const Text("Start Timer"),
            style: style,
          ),
        ],
      ),
    );
  }
}

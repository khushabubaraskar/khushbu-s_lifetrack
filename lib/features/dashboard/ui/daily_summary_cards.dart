import 'package:flutter/material.dart';
import 'summary_card.dart';

class DailySummaryCards extends StatelessWidget {
  final int habitsCompleted;
  final int totalHabits;
  final String moodEmoji;
  final String focusTime;
  final String totalSpent;

  const DailySummaryCards({
    super.key,
    required this.habitsCompleted,
    required this.totalHabits,
    required this.moodEmoji,
    required this.focusTime,
    required this.totalSpent,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          SummaryCard(
            title: "Habits",
            value: "$habitsCompleted/$totalHabits",
            icon: Icons.check_circle,
            iconColor: Colors.green,
          ),
          SummaryCard(
            title: "Mood",
            value: moodEmoji,
            icon: Icons.emoji_emotions,
            iconColor: Colors.orange,
          ),
          SummaryCard(
            title: "Focus",
            value: focusTime,
            icon: Icons.timer,
            iconColor: Colors.blue,
          ),
          SummaryCard(
            title: "Spent",
            value: totalSpent,
            icon: Icons.attach_money,
            iconColor: Colors.red,
          ),
        ],
      ),
    );
  }
}

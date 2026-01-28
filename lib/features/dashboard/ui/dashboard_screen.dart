import 'package:flutter/material.dart';
import 'greeting_header.dart';
import 'daily_summary_cards.dart';
import 'quick_actions_row.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // These should be pulled from provider or database
    final int habitsCompleted = 3;
    final int totalHabits = 5;
    final String moodEmoji = "😊";
    final String focusTime = "50m";
    final String totalSpent = "₹1200";

    return Scaffold(
      appBar: AppBar(
        title: const Text("LifeTrack Dashboard"),
        backgroundColor: Colors.teal.shade100,
        foregroundColor: Colors.black87,
      ),
      backgroundColor: Colors.teal.shade50,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const GreetingHeader(),
            DailySummaryCards(
              habitsCompleted: habitsCompleted,
              totalHabits: totalHabits,
              moodEmoji: moodEmoji,
              focusTime: focusTime,
              totalSpent: totalSpent,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text("Quick Actions", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
            const QuickActionsRow(),
          ],
        ),
      ),
    );
  }
}

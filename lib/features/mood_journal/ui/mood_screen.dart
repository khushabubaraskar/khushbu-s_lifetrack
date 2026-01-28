import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mood_provider.dart';
import '../model/mood_entry.dart';

class MoodScreen extends ConsumerWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moods = ref.watch(moodListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Mood Journal")),
      body: moods.isEmpty
          ? const Center(child: Text("No mood entries yet."))
          : ListView.builder(
        itemCount: moods.length,
        itemBuilder: (context, index) {
          final entry = moods[index];
          return ListTile(
            leading: Text(_emojiForMood(entry.mood), style: const TextStyle(fontSize: 24)),
            title: Text(entry.note ?? "No note"),
            subtitle: Text(entry.date.toLocal().toString().split(' ')[0]),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => ref.read(moodListProvider.notifier).deleteMood(entry),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddMoodDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddMoodDialog(BuildContext context, WidgetRef ref) {
    int selectedMood = 2;
    final noteController = TextEditingController();
    final tagController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Log Your Mood"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: 10,
              children: List.generate(5, (i) => GestureDetector(
                onTap: () => selectedMood = i,
                child: Text(
                  _emojiForMood(i),
                  style: const TextStyle(fontSize: 28),
                ),
              )),
            ),
            TextField(
              controller: noteController,
              decoration: const InputDecoration(labelText: "Optional Note"),
            ),
            TextField(
              controller: tagController,
              decoration: const InputDecoration(labelText: "Tags (comma-separated)"),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final entry = MoodEntry(
                mood: selectedMood,
                date: DateTime.now(),
                note: noteController.text.trim().isEmpty ? null : noteController.text.trim(),
                tags: tagController.text.isEmpty
                    ? []
                    : tagController.text.split(',').map((e) => e.trim()).toList(),
              );
              ref.read(moodListProvider.notifier).addMood(entry);
              Navigator.pop(ctx);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  String _emojiForMood(int mood) {
    switch (mood) {
      case 0:
        return "😞";
      case 1:
        return "😐";
      case 2:
        return "🙂";
      case 3:
        return "😊";
      case 4:
        return "😁";
      default:
        return "❓";
    }
  }
}

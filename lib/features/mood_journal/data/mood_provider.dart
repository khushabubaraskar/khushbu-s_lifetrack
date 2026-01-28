import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../model/mood_entry.dart';

final moodBoxProvider = Provider<Box<MoodEntry>>((ref) {
  return Hive.box<MoodEntry>('moods');
});

final moodListProvider = StateNotifierProvider<MoodListNotifier, List<MoodEntry>>((ref) {
  final box = ref.watch(moodBoxProvider);
  return MoodListNotifier(box);
});

class MoodListNotifier extends StateNotifier<List<MoodEntry>> {
  final Box<MoodEntry> box;

  MoodListNotifier(this.box) : super(box.values.toList());

  void addMood(MoodEntry entry) {
    box.add(entry);
    state = box.values.toList();
  }

  void deleteMood(MoodEntry entry) {
    entry.delete();
    state = box.values.toList();
  }
}

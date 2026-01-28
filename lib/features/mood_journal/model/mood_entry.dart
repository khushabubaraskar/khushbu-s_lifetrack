import 'package:hive/hive.dart';

part 'mood_entry.g.dart';

@HiveType(typeId: 1)
class MoodEntry extends HiveObject {
  @HiveField(0)
  int mood; // e.g. 0-4 scale
  @HiveField(1)
  DateTime date;
  @HiveField(2)
  String? note;
  @HiveField(3)
  List<String>? tags;

  MoodEntry({
    required this.mood,
    required this.date,
    this.note,
    this.tags,
  });
}

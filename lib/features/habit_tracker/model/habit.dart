import 'package:hive/hive.dart';

part 'habit.g.dart';

@HiveType(typeId: 0)
class Habit extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  DateTime createdAt;

  @HiveField(2)
  List<DateTime> completedDates;

  Habit({
    required this.title,
    required this.createdAt,
    List<DateTime>? completedDates,
  }) : completedDates = completedDates ?? [];
}

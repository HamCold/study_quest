import 'package:isar/isar.dart';

part 'task.g.dart';

@Collection()
class Task {
  Id id = Isar.autoIncrement;

  @Index() // Index Wajib untuk Sorting
  late String title;

  late String description;

  @Index() // Index Wajib untuk Sorting
  @Enumerated(EnumType.name)
  late TaskCategory category;

  @Index() // Index Wajib untuk Sorting
  @Enumerated(EnumType.name)
  late TaskDifficulty difficulty;

  @Index() // Index Wajib untuk Sorting
  late int rewardPoints;

  @Enumerated(EnumType.name)
  late TaskStatus status;

  @Index() // Index Wajib untuk Sorting
  late DateTime createdAt;

  @Index() // Index Wajib untuk Sorting
  DateTime? dueDate;

  DateTime? completedAt;

  Task({
    this.id = Isar.autoIncrement,
    required this.title,
    required this.description,
    required this.category,
    required this.difficulty,
    required this.rewardPoints,
    this.status = TaskStatus.pending,
    required this.createdAt,
    this.dueDate,
    this.completedAt,
  });
}

enum TaskCategory { study, work, health, finance, personal, other }

enum TaskDifficulty { easy, medium, hard }

enum TaskStatus { pending, completed, failed }

enum TaskSortBy {
  createdAt,
  dueDate,
  title,
  category,
  difficulty,
  rewardPoints,
}

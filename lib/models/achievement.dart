import 'package:isar/isar.dart';

part 'achievement.g.dart';

@Collection()
// Hapus anotasi @Index yang sebelumnya bermasalah
class Achievement {
  Id id = Isar.autoIncrement;

  // FIX: Menggunakan composite index di level field (workaround Isar v3/v2)
  // Field 'title' menjadi awal dari index gabungan yang unik
  @Index(
    composite: [
      CompositeIndex('triggerKey'), // Gabungkan dengan triggerKey
    ],
    unique: true,
  ) // Jadikan kombinasi title dan triggerKey unik
  late String title;

  late String description;

  late int bonusPoints;

  // Key untuk achievement. Sekarang ini adalah bagian dari composite index di atas.
  late String triggerKey;

  late int requiredValue;

  late bool isAchieved = false;

  DateTime? achievedAt;

  Achievement({
    required this.title,
    required this.description,
    required this.bonusPoints,
    required this.triggerKey,
    required this.requiredValue,
    this.isAchieved = false,
    this.achievedAt,
  });
}

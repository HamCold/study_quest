import 'package:isar/isar.dart';

part 'player_profile.g.dart';

@collection
class PlayerProfile {
  // Hanya ada satu profil pengguna, jadi kita set ID-nya tetap 1.
  Id id = 1;

  late String playerName;
  late int totalPoints;
  late int level;

  // PROPERTI BARU YANG DITAMBAHKAN (untuk mengatasi Error 1)
  late int completedTasks;
  late int failedTasks;
  // ---

  late DateTime lastActivity;

  PlayerProfile({
    this.id = 1,
    this.playerName = 'Ilham, The Learner',
    this.totalPoints = 0,
    this.level = 1,
    // PARAMETER KONSTRUKTOR YANG DITAMBAHKAN (untuk mengatasi Error 1)
    this.completedTasks = 0,
    this.failedTasks = 0,
    // ---
    required this.lastActivity,
  });
}

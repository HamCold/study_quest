import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/player_profile.dart';
import '../models/task.dart';
import '../models/achievement.dart'; // Import model achievement

class IsarService {
  late Future<Isar> db;

  IsarService() {
    db = openIsar();
  }

  // --- DATABASE INITIALIZATION ---

  Future<Isar> openIsar() async {
    final dir = await getApplicationDocumentsDirectory();

    if (Isar.instanceNames.isEmpty) {
      final isar = await Isar.open(
        [
          TaskSchema,
          PlayerProfileSchema,
          AchievementSchema,
        ], // TAMBAH ACHIEVEMENT
        directory: dir.path,
        inspector: true,
      );
      await _initPlayerProfile(isar); // Pastikan profil pemain ada
      await _initAchievements(isar); // INISIALISASI ACHIEVEMENT
      return isar;
    }
    return Future.value(Isar.getInstance());
  }

  // Fungsi inisialisasi PlayerProfile (DARI QUEST SEBELUMNYA)
  Future<void> _initPlayerProfile(Isar isar) async {
    final profileCount = await isar.playerProfiles.count();
    if (profileCount == 0) {
      final initialProfile = PlayerProfile(
        level: 1,
        totalPoints: 0,
        completedTasks: 0,
        failedTasks: 0,
        lastActivity: DateTime.now().subtract(
          const Duration(days: 1),
        ), // Inisialisasi LastActivity kemarin
      );
      await isar.writeTxn(() => isar.playerProfiles.put(initialProfile));
    }
  }

  // --- ACHIEVEMENT LOGIC (BARU) ---

  // Daftar statis semua achievements yang ada di aplikasi
  static final List<Achievement> allAchievements = [
    Achievement(
      title: 'The Apprentice',
      description: 'Selesaikan Quest pertamamu.',
      bonusPoints: 50,
      triggerKey: 'COMPLETE_TASKS',
      requiredValue: 1,
    ),
    Achievement(
      title: 'Quest Master',
      description: 'Selesaikan 10 Quest.',
      bonusPoints: 200,
      triggerKey: 'COMPLETE_TASKS',
      requiredValue: 10,
    ),
    Achievement(
      title: 'Veteran',
      description: 'Selesaikan 50 Quest.',
      bonusPoints: 1000,
      triggerKey: 'COMPLETE_TASKS',
      requiredValue: 50,
    ),
    Achievement(
      title: 'First Step',
      description: 'Raih Level 2.',
      bonusPoints: 150,
      triggerKey: 'REACH_LEVEL',
      requiredValue: 2,
    ),
    Achievement(
      title: 'Elite Student',
      description: 'Raih Level 5.',
      bonusPoints: 500,
      triggerKey: 'REACH_LEVEL',
      requiredValue: 5,
    ),
  ];

  // Fungsi untuk inisialisasi Achievement (dipanggil saat openIsar)
  Future<void> _initAchievements(Isar isar) async {
    await isar.writeTxn(() async {
      for (final ach in allAchievements) {
        // Cari achievement berdasarkan triggerKey dan title
        final existingAch = await isar.achievements
            .filter()
            .triggerKeyEqualTo(ach.triggerKey)
            .titleEqualTo(ach.title)
            .findFirst();

        if (existingAch == null) {
          // Hanya masukkan achievement baru jika belum ada
          await isar.achievements.put(ach);
        }
      }
    });
  }

  // Fungsi pengecek Achievement yang akan dipanggil setiap ada perubahan
  // FIX: FUNGSI INI KINI MENGASUMSIKAN SEDANG BERJALAN DI DALAM TRANSAKSI UTAMA (updateTaskStatus)
  Future<List<Achievement>> checkAchievements({
    int? completedTasksCount,
    int? currentLevel,
  }) async {
    final isar = await db;
    final List<Achievement> newlyAchieved = [];

    // 1. Pengecekan 'COMPLETE_TASKS'
    if (completedTasksCount != null) {
      final unachievedTasks = await isar.achievements
          .filter()
          .triggerKeyEqualTo('COMPLETE_TASKS')
          .isAchievedEqualTo(false)
          .findAll();

      for (final ach in unachievedTasks) {
        if (completedTasksCount >= ach.requiredValue) {
          ach.isAchieved = true;
          ach.achievedAt = DateTime.now();
          newlyAchieved.add(ach);
        }
      }
    }

    // 2. Pengecekan 'REACH_LEVEL'
    if (currentLevel != null) {
      final unachievedLevels = await isar.achievements
          .filter()
          .triggerKeyEqualTo('REACH_LEVEL')
          .isAchievedEqualTo(false)
          .findAll();

      for (final ach in unachievedLevels) {
        if (currentLevel >= ach.requiredValue) {
          ach.isAchieved = true;
          ach.achievedAt = DateTime.now();
          newlyAchieved.add(ach);
        }
      }
    }

    // Simpan semua achievement yang baru didapatkan dan berikan poin
    if (newlyAchieved.isNotEmpty) {
      // FIX: HAPUS isar.writeTxn di sini.
      // Operasi putAll dan put PlayerProfile akan dijalankan dalam transaksi pemanggil.

      // Simpan Achievements yang baru didapatkan
      await isar.achievements.putAll(newlyAchieved);

      // Berikan poin bonus ke PlayerProfile
      final profile = await isar.playerProfiles.get(1); // ID profil selalu 1
      if (profile != null) {
        final totalBonus = newlyAchieved.fold<int>(
          0,
          (sum, ach) => sum + ach.bonusPoints,
        );

        profile.totalPoints += totalBonus;
        // Simpan profile (Ini akan berjalan dalam transaksi pemanggil)
        await isar.playerProfiles.put(profile);
      }
    }

    return newlyAchieved;
  }

  // --- END ACHIEVEMENT LOGIC ---

  // --- PLAYER PROFILE & STREAK LOGIC ---

  Stream<PlayerProfile> getPlayerProfile() async* {
    final isar = await db;
    yield* isar.playerProfiles
        .watchLazy()
        .asyncExpand((_) async* {
          final profile = await isar.playerProfiles.get(1);
          if (profile != null) {
            yield profile;
          }
        })
        .handleError((e) {
          // Tambahkan error handling jika diperlukan
          print("Error streaming PlayerProfile: $e");
        });
  }

  // FIX: HAPUS isar.writeTxn di sini, karena fungsi ini dipanggil dari updateTaskStatus
  Future<void> updatePlayerProfile({
    int? pointsToAdd,
    bool taskCompleted = false,
    bool taskFailed = false,
  }) async {
    final isar = await db;
    // HAPUS: await isar.writeTxn(() async {
    final profile = await isar.playerProfiles.get(1);

    if (profile != null) {
      // 1. Update Points
      if (pointsToAdd != null) {
        profile.totalPoints += pointsToAdd;
      }

      // 2. Update Task Counts
      if (taskCompleted) {
        profile.completedTasks += 1;
      }
      if (taskFailed) {
        profile.failedTasks += 1;
      }

      // 3. Update Level (XP = Poin. Level up setiap 1000 Pts)
      final int newLevel = (profile.totalPoints ~/ 1000) + 1;
      if (newLevel > profile.level) {
        profile.level = newLevel;
        // Panggil achievement check saat level up! (tanpa writeTxn internal)
        await checkAchievements(currentLevel: newLevel);
      }

      // 4. Update Activity (Untuk Streak)
      if (taskCompleted || taskFailed) {
        profile.lastActivity = DateTime.now();
      }

      // Put PlayerProfile (Ini akan berjalan dalam transaksi pemanggil)
      await isar.playerProfiles.put(profile);
    }
    // HAPUS: });
  }

  Future<int> calculateStreak() async {
    final isar = await db;
    final profile = await isar.playerProfiles.get(1);
    // ... (logic calculateStreak tidak diubah) ...
    if (profile == null) return 0;

    DateTime today = DateTime.now().toLocal();
    DateTime lastActivity = profile.lastActivity.toLocal();
    int streak = 0;

    // Cek apakah aktivitas hari ini sudah ada (reset waktu ke tengah malam)
    bool activityToday =
        lastActivity.year == today.year &&
        lastActivity.month == today.month &&
        lastActivity.day == today.day;

    // Mulai dari hari terakhir beraktivitas (atau kemarin jika sudah beraktivitas hari ini)
    DateTime checkDate = activityToday
        ? today
        : lastActivity.year == 1970
        ? today
        : lastActivity; // Hindari 1970

    if (activityToday) {
      streak = 1;
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    // Lakukan loop mundur
    while (true) {
      DateTime dayBefore = checkDate.subtract(const Duration(days: 1));

      // Ambil semua tasks yang diselesaikan/gagal pada dayBefore
      // Gunakan filter berdasarkan rentang waktu dayBefore 00:00:00 sampai 23:59:59
      final tasksInDayBefore = await isar.tasks
          .filter()
          .completedAtIsNotNull()
          .and()
          .completedAtBetween(
            DateTime(dayBefore.year, dayBefore.month, dayBefore.day),
            DateTime(
              dayBefore.year,
              dayBefore.month,
              dayBefore.day,
              23,
              59,
              59,
            ),
          )
          .count();

      // Jika ada aktivitas kemarin, lanjutkan streak
      if (tasksInDayBefore > 0) {
        streak++;
        checkDate = dayBefore;
      } else {
        // Jika hari ini sudah beraktivitas dan streak > 0
        if (activityToday) return streak;

        // Jika hari ini belum beraktivitas, cek apakah kemarin ada aktivitas
        final tasksInLastActivity = await isar.tasks
            .filter()
            .completedAtIsNotNull()
            .and()
            .completedAtBetween(
              DateTime(lastActivity.year, lastActivity.month, lastActivity.day),
              DateTime(
                lastActivity.year,
                lastActivity.month,
                lastActivity.day,
                23,
                59,
                59,
              ),
            )
            .count();

        if (tasksInLastActivity > 0) {
          return streak + 1;
        }

        return streak;
      }

      // Batasan: Jangan terlalu jauh ke masa lalu
      if (dayBefore.year < today.year - 1) break;
    }
    return streak;
  }

  // --- TASK CRUD & STATUS MANAGEMENT ---

  Future<void> saveTask(Task task) async {
    final isar = await db;
    await isar.writeTxn(() => isar.tasks.put(task));
  }

  // Di sini dipanggil updatePlayerProfile dan checkAchievements
  Future<void> updateTaskStatus(Id id, TaskStatus newStatus) async {
    final isar = await db;

    // FIX: INI ADALAH TRANSAKSI UTAMA. Semua operasi tulis (task, profile, achievement) HARUS ada di dalam sini.
    await isar.writeTxn(() async {
      Task? task = await isar.tasks.get(id);

      if (task != null) {
        int points = 0;
        bool completed = false;
        bool failed = false;

        // Logika Poin & Status
        if (newStatus == TaskStatus.completed &&
            task.status != TaskStatus.completed) {
          points = task.rewardPoints;
          completed = true;
          task.completedAt = DateTime.now();
        } else if (newStatus == TaskStatus.failed &&
            task.status != TaskStatus.failed) {
          points = -task.rewardPoints; // Poin dikurangi jika gagal
          failed = true;
          task.completedAt = DateTime.now();
        } else if (newStatus == TaskStatus.pending &&
            task.status != TaskStatus.pending) {
          // Jika status di-reset dari completed/failed ke pending
          // Hitung kembali poin yang harus dikembalikan
          if (task.status == TaskStatus.completed) {
            points = -task.rewardPoints; // Kurangi poin yang sudah didapat
          } else if (task.status == TaskStatus.failed) {
            points = task.rewardPoints; // Kembalikan poin yang hilang
          }
          task.completedAt = null; // Reset waktu selesai

          // Batalkan notifikasi lama, lalu jadwalkan ulang jika ada dueDate
          // NotificationService.cancelNotification(task.id);
          // if (task.dueDate != null) {
          //    NotificationService.scheduleTaskNotification(task);
          // }
        }

        task.status = newStatus;
        await isar.tasks.put(task); // Operasi tulis 1

        // Panggil updatePlayerProfile (Sekarang tidak ada transaksi bersarang)
        await updatePlayerProfile(
          pointsToAdd: points,
          taskCompleted: completed,
          taskFailed: failed,
        );

        // Setelah taskCompleted/failed bertambah, cek achievement
        if (completed || failed) {
          final profile = await isar.playerProfiles.get(1);
          if (profile != null) {
            // checkAchievements akan melakukan isar.put(profile) dan isar.putAll(achievements)
            // Keduanya kini berjalan di dalam writeTxn ini.
            await checkAchievements(
              completedTasksCount: profile.completedTasks,
            );
          }
        }
      }
    });
  }

  Future<void> deleteTask(Id id) async {
    final isar = await db;
    await isar.writeTxn(() => isar.tasks.delete(id));
  }

  // --- TASK STREAMING & QUERY ---

  Stream<List<Task>> listenToTasks({
    required TaskSortBy sortBy,
    required bool ascending,
    TaskCategory? categoryFilter,
  }) async* {
    final isar = await db;

    // 1. Definisikan Awal Query (Hanya Filter)
    var initialQuery = isar.tasks
        .filter()
        .statusEqualTo(TaskStatus.pending)
        .and()
        .optional(
          categoryFilter != null,
          (q) => q.categoryEqualTo(categoryFilter!),
        );

    // 2. Terapkan Sorting dalam sebuah fungsi terpisah yang diketik dengan benar
    QueryBuilder<Task, Task, QAfterSortBy> applySorting(
      QueryBuilder<Task, Task, QAfterFilterCondition> q,
    ) {
      switch (sortBy) {
        case TaskSortBy.dueDate:
          return ascending ? q.sortByDueDate() : q.sortByDueDateDesc();
        case TaskSortBy.title:
          return ascending ? q.sortByTitle() : q.sortByTitleDesc();
        case TaskSortBy.category:
          return ascending ? q.sortByCategory() : q.sortByCategoryDesc();
        case TaskSortBy.difficulty:
          return ascending ? q.sortByDifficulty() : q.sortByDifficultyDesc();
        case TaskSortBy.rewardPoints:
          return ascending
              ? q.sortByRewardPoints()
              : q.sortByRewardPointsDesc();
        case TaskSortBy.createdAt:
          return ascending ? q.sortByCreatedAt() : q.sortByCreatedAtDesc();
      }
    }

    // 3. Gabungkan Query dan Sorting, lalu tonton hasilnya.
    // Kita panggil applySorting dengan initialQuery sebagai input.
    yield* applySorting(initialQuery).watch(fireImmediately: true);
  }

  Stream<List<Task>> getHistoryTasks() async* {
    final isar = await db;
    yield* isar.tasks
        .filter()
        .statusEqualTo(TaskStatus.completed)
        .or()
        .statusEqualTo(TaskStatus.failed)
        .sortByCompletedAtDesc() // Urutkan riwayat dari yang terbaru
        .watch(fireImmediately: true);
  }

  // Fungsi baru untuk mengambil semua achievement
  Future<List<Achievement>> getAllAchievements() async {
    final isar = await db;
    return isar.achievements.where().findAll();
  }

  Stream<Task?> getTaskStream(Id taskId) async* {
    final isar = await db;
    yield* isar.tasks.watchObject(taskId, fireImmediately: true);
  }
}

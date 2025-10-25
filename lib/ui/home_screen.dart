// lib/ui/home_screen.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_quest_app/main.dart' hide isarService;
import '../models/player_profile.dart';
import '../db/isar_service.dart';
import '../models/task.dart';
import '../widgets/category_filter_chips.dart';
import 'create_task_screen.dart';
import '../widgets/task_list_item.dart';

// State Management Lokal untuk Sorting
class SortState {
  TaskSortBy sortBy;
  bool ascending;

  SortState({required this.sortBy, required this.ascending});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // State untuk kontrol Sorting
  SortState _sortState = SortState(sortBy: TaskSortBy.dueDate, ascending: true);

  // State untuk menampung nilai streak
  int _currentStreak = 0;
  final IsarService isarService = IsarService();

  // Notifier untuk mendengarkan perubahan filter kategori
  final ValueNotifier<TaskCategory?> _categoryFilterNotifier =
      selectedCategoryNotifier;

  @override
  void initState() {
    super.initState();
    // Panggil fungsi untuk menghitung streak saat inisialisasi
    _updateStreak();
    // Tambahkan listener agar streak terupdate saat ada perubahan di DB
    isarService.getPlayerProfile().listen((_) => _updateStreak());
  }

  // Fungsi untuk menghitung dan memperbarui Streak
  void _updateStreak() async {
    final streak = await isarService.calculateStreak();
    if (mounted) {
      setState(() {
        _currentStreak = streak;
      });
    }
  }

  // Widget Pembantu: Player Profile Header
  Widget _buildProfileHeader(PlayerProfile profile) {
    // Menghitung poin yang dibutuhkan untuk level berikutnya
    final int nextLevel = profile.level + 1;
    final int targetPoints = nextLevel * 1000;
    final int currentPoints = profile.totalPoints;
    targetPoints -
        (currentPoints % 1000 == 0 && currentPoints > 0
            ? 1000
            : currentPoints % 1000);
    final double progress = (currentPoints % 1000) / 1000.0;

    // Format Poin
    final pointFormatter = NumberFormat.compact();

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BARIS 1: Judul dan Tanggal
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Quest Log',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                Text(
                  DateFormat('EEE, d MMM', 'id').format(DateTime.now()),
                  style: const TextStyle(fontSize: 14, color: Colors.white70),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // BARIS 2: LEVEL, POIN, DAN STREAK
            Row(
              children: [
                // LEVEL Badge
                _buildInfoBadge(
                  label: 'LEVEL',
                  value: profile.level.toString(),
                  color: accentColor,
                  icon: Icons.shield,
                ),
                const SizedBox(width: 15),
                // POIN Badge
                _buildInfoBadge(
                  label: 'TOTAL POIN',
                  value: pointFormatter.format(profile.totalPoints),
                  color: Colors.white,
                  icon: Icons.toll,
                ),
                const SizedBox(width: 15),
                // STREAK Badge
                _buildInfoBadge(
                  label: 'STREAK',
                  value: '$_currentStreak Hari',
                  color: Colors.red.shade400,
                  icon: Icons.local_fire_department,
                ),
              ],
            ),
            const SizedBox(height: 15),

            // BARIS 3: PROGRESS BAR (XP ke Level Berikutnya)
            const Text(
              'Progress ke Level Berikutnya:',
              style: TextStyle(fontSize: 12, color: Colors.white70),
            ),
            const SizedBox(height: 5),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white38,
              color: accentColor,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 5),
            Text(
              '${(progress * 100).toStringAsFixed(0)}% (${currentPoints % 1000} / 1000 XP)',
              style: const TextStyle(fontSize: 11, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu untuk Badge Level/Poin/Streak
  Widget _buildInfoBadge({
    required String label,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(icon, size: 16, color: color),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget Dropdown untuk Sorting
  Widget _buildSortDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: primaryColor, width: 1),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<TaskSortBy>(
          value: _sortState.sortBy,
          icon: Icon(Icons.sort, color: primaryColor),
          style: const TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
          onChanged: (TaskSortBy? newValue) {
            if (newValue != null) {
              setState(() {
                // Toggle ascending jika tombol sort yang sama ditekan
                if (newValue == _sortState.sortBy) {
                  _sortState.ascending = !_sortState.ascending;
                }
                _sortState.sortBy = newValue;
              });
            }
          },
          items: TaskSortBy.values.map<DropdownMenuItem<TaskSortBy>>((
            TaskSortBy value,
          ) {
            return DropdownMenuItem<TaskSortBy>(
              value: value,
              child: Text('Urutkan: ${value.name.toUpperCase()}'),
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Bagian 1: Player Profile Header (StreamBuilder)
          StreamBuilder<PlayerProfile>(
            stream: isarService.getPlayerProfile(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return _buildProfileHeader(
                  PlayerProfile(lastActivity: DateTime.now()),
                ); // Fallback
              }
              if (!snapshot.hasData) {
                // Tampilkan skeleton/loading state
                return _buildProfileHeader(
                  PlayerProfile(lastActivity: DateTime.now()),
                );
              }
              final profile = snapshot.data!;
              return _buildProfileHeader(profile);
            },
          ),

          // Bagian 2: Filter & Sort Controls
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Tombol Filter/Sort
                const Text(
                  'QUEST BOARD',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                _buildSortDropdown(),
              ],
            ),
          ),

          // Bagian 3: Category Filter Chips
          const CategoryFilterChips(),

          // Bagian 4: Task List (StreamBuilder)
          Expanded(
            child: ValueListenableBuilder<TaskCategory?>(
              valueListenable: _categoryFilterNotifier,
              builder: (context, selectedCategory, child) {
                // Stream reaktif yang menggabungkan Sort State dan Category Filter
                return StreamBuilder<List<Task>>(
                  stream: isarService.listenToTasks(
                    sortBy: _sortState.sortBy,
                    ascending: _sortState.ascending,
                    categoryFilter:
                        selectedCategory, // Kirim filter kategori ke IsarService
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final tasks = snapshot.data ?? [];

                    // Empty State Baru
                    if (tasks.isEmpty) {
                      return _buildEmptyState();
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.only(top: 8, bottom: 80),
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final task = tasks[index];
                        return TaskListItem(task: task);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateTaskScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  // Widget Pembantu: Empty State
  Widget _buildEmptyState() {
    final String message = _categoryFilterNotifier.value == null
        ? 'Selamat! Tidak ada Quest yang tertunda.\nSaatnya buat Quest baru!'
        : 'Tidak ada Quest "${_categoryFilterNotifier.value?.name.toUpperCase()}" yang tertunda.';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.forest, size: 80, color: primaryColor.withOpacity(0.6)),
            const SizedBox(height: 20),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

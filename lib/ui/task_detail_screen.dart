// lib/ui/task_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../main.dart'; // Untuk primaryColor, accentColor, dan isarService
import '../models/task.dart';
import 'package:study_quest_app/ui/edit_task_screen.dart'; // Untuk navigasi ke Edit Screen

class TaskDetailScreen extends StatelessWidget {
  final int taskId;
  const TaskDetailScreen({super.key, required this.taskId});

  // Fungsi Pembantu untuk mendapatkan warna Category (Sama seperti TaskListItem)
  Color _getCategoryColor(TaskCategory category) {
    switch (category) {
      case TaskCategory.study:
        return Colors.indigo.shade600;
      case TaskCategory.work:
        return Colors.teal.shade600;
      case TaskCategory.health:
        return Colors.pink.shade600;
      case TaskCategory.finance:
        return Colors.green.shade600;
      case TaskCategory.personal:
        return Colors.orange.shade600;
      case TaskCategory.other:
        return Colors.grey.shade600;
    }
  }

  // Fungsi Pembantu untuk mendapatkan Ikon berdasarkan Kesulitan
  IconData _getDifficultyIcon(TaskDifficulty difficulty) {
    switch (difficulty) {
      case TaskDifficulty.easy:
        return Icons.star_border;
      case TaskDifficulty.medium:
        return Icons.star_half;
      case TaskDifficulty.hard:
        return Icons.star;
    }
  }

  // Fungsi Pembantu untuk menampilkan dialog konfirmasi Hapus
  void _confirmDeletion(BuildContext context, int id, String title) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Hapus Quest Permanen?"),
          content: Text(
            "Yakin ingin menghapus Quest \"$title\"? Aksi ini tidak bisa dibatalkan.",
          ),
          actions: <Widget>[
            TextButton(
              child: const Text("Batal"),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text("Hapus", style: TextStyle(color: Colors.red)),
              onPressed: () {
                isarService.deleteTask(id);
                // Tutup dialog, lalu kembali ke layar sebelumnya (Home/History)
                Navigator.of(context).pop();
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Quest "$title" telah dihapus.')),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // StreamBuilder mendengarkan perubahan pada Quest spesifik ini
    return StreamBuilder<Task?>(
      stream: isarService.getTaskStream(taskId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final Task? task = snapshot.data;

        // --- Kasus 1: Quest tidak ditemukan atau sudah dihapus
        if (task == null) {
          // Navigasi kembali setelah Quest dihapus
          // (Ini penting agar pengguna tidak terjebak di layar kosong)
          Future.microtask(() => Navigator.of(context).pop());
          return const Scaffold();
        }

        // --- Kasus 2: Quest ditemukan, tampilkan detail

        final Color categoryColor = _getCategoryColor(task.category);
        final bool isPending = task.status == TaskStatus.pending;
        // Format tanggal menggunakan format lokal Indonesia yang sudah diinisialisasi di main.dart
        final String formattedTime = task.dueDate != null
            ? DateFormat(
                'EEEE, dd MMMM yyyy (HH:mm)',
                'id',
              ).format(task.dueDate!)
            : 'Tidak Ada Batas Waktu';

        Color statusIconColor;
        String statusText;
        if (task.status == TaskStatus.completed) {
          statusIconColor = Colors.green.shade700;
          statusText = "Selesai";
        } else if (task.status == TaskStatus.failed) {
          statusIconColor = Colors.red.shade700;
          statusText = "Gagal";
        } else {
          statusIconColor = primaryColor;
          statusText = "Menunggu";
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text("Detail Quest"),
            actions: [
              // Tombol Edit (Hanya tampil jika pending)
              if (isPending)
                IconButton(
                  icon: const Icon(Icons.edit, color: accentColor),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditTaskScreen(taskToEdit: task),
                      ),
                    );
                  },
                ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // === HEADER: TITLE DAN KATEGORI (Quest Log Style) ===
                Container(
                  padding: const EdgeInsets.all(16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: categoryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: categoryColor, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Kategori Chip
                      Chip(
                        label: Text(
                          task.category.name.toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                        backgroundColor: categoryColor,
                      ),
                      const SizedBox(height: 8),
                      // Judul
                      Text(
                        task.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Reward dan Status Ringkas
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildRewardChip(task.rewardPoints),

                          Row(
                            children: [
                              Text(
                                statusText,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: statusIconColor,
                                  decoration: isPending
                                      ? TextDecoration.none
                                      : TextDecoration.lineThrough,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Icon(
                                isPending
                                    ? Icons.pending_actions
                                    : Icons.check_circle_outline,
                                color: statusIconColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // === DETAIL: DESKRIPSI ===
                const Text(
                  "Deskripsi Quest",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                const Divider(color: primaryColor, thickness: 1.5),
                Text(
                  task.description,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),

                const SizedBox(height: 20),

                // === DETAIL: METADATA ===
                _buildMetadataRow(
                  icon: _getDifficultyIcon(task.difficulty),
                  label: "Tingkat Kesulitan",
                  value: task.difficulty.name.toUpperCase(),
                  color: primaryColor,
                ),
                _buildMetadataRow(
                  icon: Icons.timer,
                  label: "Batas Waktu Target",
                  value: formattedTime,
                  // Warna merah jika ada Due Date untuk penekanan waktu
                  color: task.dueDate == null
                      ? Colors.grey
                      : Colors.red.shade400,
                ),
                _buildMetadataRow(
                  icon: Icons.access_time_filled,
                  label: "Quest Dibuat",
                  value: DateFormat('dd/MM/yyyy HH:mm').format(task.createdAt),
                  color: Colors.grey.shade600,
                ),

                const SizedBox(height: 30),

                // === ACTION BUTTONS (Jika Pending) ===
                if (isPending)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // Tombol Gagal
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            isarService.updateTaskStatus(
                              task.id,
                              TaskStatus.failed,
                            );
                            Navigator.of(context).pop(); // Kembali setelah aksi
                          },
                          icon: const Icon(Icons.close, color: Colors.red),
                          label: const Text(
                            "Gagal",
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Tombol Selesai
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            isarService.updateTaskStatus(
                              task.id,
                              TaskStatus.completed,
                            );
                            Navigator.of(context).pop(); // Kembali setelah aksi
                          },
                          icon: const Icon(Icons.check, color: Colors.white),
                          label: const Text(
                            "Selesaikan Quest",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  // === ACTION BUTTONS (Jika Completed/Failed) ===
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton.icon(
                        onPressed: () =>
                            _confirmDeletion(context, task.id, task.title),
                        icon: const Icon(
                          Icons.delete_forever,
                          color: Colors.grey,
                        ),
                        label: const Text(
                          "Hapus Permanen dari Riwayat",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget Pembantu untuk baris metadata
  Widget _buildMetadataRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget Pembantu untuk Chip Reward
  Widget _buildRewardChip(int points) {
    return Chip(
      avatar: const Icon(Icons.flash_on, color: Colors.white, size: 18),
      label: Text(
        '+$points Poin',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontSize: 13,
        ),
      ),
      backgroundColor: accentColor,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}

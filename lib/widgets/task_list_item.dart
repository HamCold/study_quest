// lib/widgets/task_list_item.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:study_quest_app/main.dart'; // Import main.dart
import 'package:study_quest_app/ui/task_detail_screen.dart'; // Ganti EditTaskScreen ke TaskDetailScreen
import '../models/task.dart';

class TaskListItem extends StatelessWidget {
  final Task task;
  const TaskListItem({super.key, required this.task});

  // Fungsi Pembantu untuk mendapatkan warna berdasarkan Status (Background Halus)
  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return Colors.white; // Biarkan putih/terang untuk Quest aktif
      case TaskStatus.completed:
        return Colors.green.shade50;
      case TaskStatus.failed:
        return Colors.red.shade50;
    }
  }

  // Fungsi Pembantu untuk mendapatkan Ikon berdasarkan Status
  IconData _getStatusIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return Icons.pending_actions;
      case TaskStatus.completed:
        return Icons.check_circle;
      case TaskStatus.failed:
        return Icons.cancel;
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

  // Fungsi Pembantu untuk mendapatkan warna Category (Digunakan untuk border)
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

  // Tambahkan fungsi konfirmasi dialog di luar widget build
  void _confirmDeletion(BuildContext context, int id, String title) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Hapus Quest Permanen?"),
          content: Text(
            "Yakin ingin menghapus Quest \"$title\" dari riwayat? Aksi ini tidak bisa dibatalkan.",
          ),
          actions: <Widget>[
            TextButton(
              child: const Text("Batal"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text("Hapus", style: TextStyle(color: Colors.red)),
              onPressed: () {
                isarService.deleteTask(id); // Panggil fungsi Hapus Permanen
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Quest "$title" dihapus dari riwayat.'),
                  ),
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
    final bool isPending = task.status == TaskStatus.pending;
    final Color cardBackgroundColor = _getStatusColor(task.status);
    final Color categoryBorderColor = _getCategoryColor(task.category);

    final String formattedTime = task.dueDate != null
        ? DateFormat('dd/MM HH:mm').format(task.dueDate!)
        : 'Tidak Ada Batas Waktu';

    // === START: Struktur Card Baru dengan Border Kiri ===
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Card(
        color: cardBackgroundColor,
        elevation: 4,
        // Wrap konten dengan InkWell untuk detail
        child: InkWell(
          onTap: () {
            // Navigasi ke Detail (TaskDetailScreen)
            Navigator.push(
              context,
              MaterialPageRoute(
                // Menggunakan TaskDetailScreen dan mengirim ID (lebih reaktif)
                builder: (context) => TaskDetailScreen(taskId: task.id),
              ),
            );
          },
          child: Container(
            // Tambahkan border kiri tebal untuk indikator Kategori
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: categoryBorderColor, width: 6.0),
              ),
            ),
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // BARIS 1: Judul, Status, dan Poin
                Row(
                  children: [
                    // Icon Status
                    Icon(
                      _getStatusIcon(task.status),
                      color: isPending
                          ? primaryColor
                          : (task.status == TaskStatus.completed
                                ? Colors.green.shade700
                                : Colors.red.shade700),
                      size: 20,
                    ),
                    const SizedBox(width: 8),

                    // Judul Quest
                    Expanded(
                      child: Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          // Tambahkan garis coret jika sudah selesai
                          decoration: isPending
                              ? TextDecoration.none
                              : TextDecoration.lineThrough,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    // Poin Reward
                    Chip(
                      avatar: const Icon(
                        Icons.flash_on,
                        color: Colors.amber,
                        size: 16,
                      ),
                      label: Text(
                        '+${task.rewardPoints}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          fontSize: 11,
                        ),
                      ),
                      backgroundColor: accentColor.withOpacity(0.5),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ],
                ),

                // BARIS 2: Deskripsi
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    task.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                  ),
                ),

                // BARIS 3: Detail Tambahan (Difficulty & Waktu Target)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Difficulty
                    Row(
                      children: [
                        Icon(
                          _getDifficultyIcon(task.difficulty),
                          size: 16,
                          color: primaryColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          task.difficulty.name.toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    // Waktu Target
                    Row(
                      children: [
                        Icon(
                          Icons.timer_outlined,
                          size: 16,
                          color: task.dueDate == null
                              ? Colors.grey
                              : Colors.red.shade400,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Target: $formattedTime',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),

                // BARIS 4: Tombol Aksi (Hanya Tampil jika Status Pending)
                if (isPending) ...[
                  const Divider(height: 20, thickness: 1),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Tombol Gagal (TextButton)
                      TextButton.icon(
                        icon: const Icon(
                          Icons.close,
                          color: Colors.red,
                          size: 20,
                        ),
                        label: const Text(
                          'Gagal',
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onPressed: () {
                          isarService.updateTaskStatus(
                            task.id,
                            TaskStatus.failed,
                          );
                        },
                      ),
                      const SizedBox(width: 8),
                      // Tombol Selesai (ElevatedButton)
                      ElevatedButton.icon(
                        icon: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 20,
                        ),
                        label: const Text(
                          'Selesai Quest',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onPressed: () {
                          isarService.updateTaskStatus(
                            task.id,
                            TaskStatus.completed,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                      ),
                    ],
                  ),
                ] else if (task.status != TaskStatus.pending) ...[
                  // Tombol Hapus hanya untuk tampilan History/Selesai
                  const Divider(height: 20, thickness: 1),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        icon: const Icon(
                          Icons.delete_forever,
                          color: Colors.grey,
                          size: 20,
                        ),
                        label: const Text(
                          'Hapus Riwayat',
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                        onPressed: () {
                          _confirmDeletion(context, task.id, task.title);
                        },
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

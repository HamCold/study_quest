// lib/ui/history_screen.dart

import 'package:flutter/material.dart';
import '../main.dart';
import '../models/task.dart';
import '../widgets/task_list_item.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  // Widget Pembantu untuk Kartu Statistik Ringkas
  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required int count,
    required Color color,
  }) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        elevation: 0,
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(icon, color: color, size: 28),
                  Text(
                    count.toString(),
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Pembantu: Empty State untuk Riwayat
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.hourglass_empty,
              size: 80,
              color: primaryColor.withOpacity(0.6),
            ),
            const SizedBox(height: 20),
            Text(
              'Riwayat Quest Anda masih kosong.\nSelesaikan Quest untuk melihat hasilnya!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Quest'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<List<Task>>(
        stream: isarService.getHistoryTasks(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final tasks = snapshot.data ?? [];

          final int completedCount = tasks
              .where((t) => t.status == TaskStatus.completed)
              .length;
          final int failedCount = tasks
              .where((t) => t.status == TaskStatus.failed)
              .length;

          // Jika Riwayat Kosong
          if (tasks.isEmpty) {
            return _buildEmptyState();
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bagian 1: Statistik Ringkas
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    _buildStatCard(
                      icon: Icons.check_circle_outline,
                      label: 'Quest Selesai',
                      count: completedCount,
                      color: Colors.green.shade700,
                    ),
                    const SizedBox(width: 10),
                    _buildStatCard(
                      icon: Icons.cancel_outlined,
                      label: 'Quest Gagal',
                      count: failedCount,
                      color: Colors.red.shade700,
                    ),
                  ],
                ),
              ),

              // Bagian 2: Daftar Riwayat
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                child: Text(
                  'TOTAL QUEST: ${tasks.length}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 80),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return TaskListItem(task: task);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

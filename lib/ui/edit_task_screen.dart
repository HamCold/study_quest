// lib/ui/edit_task_screen.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../db/isar_service.dart';
import '../main.dart' hide isarService;
import '../models/task.dart';

class EditTaskScreen extends StatefulWidget {
  final Task taskToEdit;
  const EditTaskScreen({super.key, required this.taskToEdit});

  @override
  State<EditTaskScreen> createState() => _EditTaskScreenState();
}

class _EditTaskScreenState extends State<EditTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers untuk input teks
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final IsarService isarService = IsarService();

  // State untuk nilai-nilai form
  late TaskCategory _selectedCategory;
  late TaskDifficulty _selectedDifficulty;
  late int _rewardPoints;

  // State untuk Due Date
  DateTime? _selectedDueDate;
  TimeOfDay? _selectedTime;

  @override
  void initState() {
    super.initState();
    // INICIALISASI DENGAN DATA TASK YANG AKAN DIEDIT
    final task = widget.taskToEdit;
    _titleController.text = task.title;
    _descriptionController.text = task.description;
    _selectedCategory = task.category;
    _selectedDifficulty = task.difficulty;
    _rewardPoints = task.rewardPoints;

    if (task.dueDate != null) {
      _selectedDueDate = DateTime(
        task.dueDate!.year,
        task.dueDate!.month,
        task.dueDate!.day,
      );
      _selectedTime = TimeOfDay.fromDateTime(task.dueDate!);
    }
  }

  // --- Fungsi Pembantu (Sama dengan Create Task Screen) ---

  // Fungsi untuk menampilkan Date Picker
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      locale: const Locale('id', 'ID'),
    );
    if (pickedDate != null) {
      setState(() {
        _selectedDueDate = pickedDate;
      });
      if (_selectedTime == null) {
        _selectTime(context);
      }
    }
  }

  // Fungsi untuk menampilkan Time Picker
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        _selectedTime = pickedTime;
      });
    }
  }

  // Menggabungkan tanggal dan waktu
  DateTime? _combineDateTime() {
    if (_selectedDueDate == null && _selectedTime == null) {
      return null;
    }

    // Jika hanya tanggal yang dipilih, gunakan waktu 00:00
    if (_selectedDueDate != null && _selectedTime == null) {
      return _selectedDueDate;
    }

    return DateTime(
      _selectedDueDate!.year,
      _selectedDueDate!.month,
      _selectedDueDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );
  }

  // FUNGSI UPDATE QUEST BARU
  void _updateQuest() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Buat objek Task baru, salin ID, createdAt, dan status yang ada
      final Task updatedTask = Task(
        id: widget.taskToEdit.id, // ID HARUS SAMA agar Isar menimpa yang lama
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        category: _selectedCategory,
        difficulty: _selectedDifficulty,
        rewardPoints: _rewardPoints,
        status: widget.taskToEdit.status, // Pertahankan status lama
        createdAt: widget.taskToEdit.createdAt, // Pertahankan waktu dibuat
        dueDate: _combineDateTime(),
        completedAt: widget.taskToEdit.completedAt, // Pertahankan completedAt
      );

      // Simpan (Update) ke database
      await isarService.saveTask(updatedTask);

      // Jika Due Date diubah, Notifikasi harus dijadwalkan ulang
      if (updatedTask.dueDate != null) {
        await isarService.updateTaskStatus(updatedTask.id, TaskStatus.pending);
        // (updateTaskStatus sudah memanggil NotificationService.scheduleTaskNotification jika dikembalikan ke pending)
      }

      // Tampilkan Notifikasi dan Kembali
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Quest Berhasil Diperbarui!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  // --- Widget Pembantu (Disederhanakan/Diambil dari CreateTaskScreen) ---

  // Widget untuk menampilkan nilai Reward Point
  Widget _buildRewardSlider() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Reward Poin',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Chip(
              avatar: const Icon(Icons.flash_on, color: accentColor, size: 18),
              label: Text('$_rewardPoints Pts'),
              backgroundColor: accentColor.withOpacity(0.3),
            ),
          ],
        ),
        Slider(
          value: _rewardPoints.toDouble(),
          min: 10,
          max: 200,
          divisions: 38,
          activeColor: accentColor,
          inactiveColor: Colors.grey.shade300,
          label: '$_rewardPoints Pts',
          onChanged: (double value) {
            setState(() {
              _rewardPoints = (value / 5).round() * 5;
            });
          },
        ),
      ],
    );
  }

  // Widget untuk Slider Kesulitan
  Widget _buildDifficultySlider() {
    final difficultyMap = {
      TaskDifficulty.easy: 'EASY (1 Bintang)',
      TaskDifficulty.medium: 'MEDIUM (2 Bintang)',
      TaskDifficulty.hard: 'HARD (3 Bintang)',
    };
    final colorMap = {
      TaskDifficulty.easy: Colors.green,
      TaskDifficulty.medium: Colors.orange,
      TaskDifficulty.hard: Colors.red,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Tingkat Kesulitan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Row(
              children: List.generate(
                _selectedDifficulty.index + 1,
                (index) => Icon(
                  Icons.star,
                  color: colorMap[_selectedDifficulty],
                  size: 20,
                ),
              ),
            ),
          ],
        ),
        Slider(
          value: _selectedDifficulty.index.toDouble(),
          min: 0,
          max: 2,
          divisions: 2,
          activeColor: colorMap[_selectedDifficulty],
          inactiveColor: Colors.grey.shade300,
          label: difficultyMap[_selectedDifficulty],
          onChanged: (double value) {
            setState(() {
              _selectedDifficulty = TaskDifficulty.values[value.round()];
            });
          },
        ),
      ],
    );
  }

  // Widget untuk Tombol Picker Tanggal/Waktu
  Widget _buildDateTimePicker() {
    final String dateText = _selectedDueDate == null
        ? 'Pilih Tanggal'
        : DateFormat('EEE, dd MMMM', 'id').format(_selectedDueDate!);
    final String timeText = _selectedTime == null
        ? 'Pilih Waktu'
        : _selectedTime!.format(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Batas Waktu (Opsional)',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            // Picker Tanggal
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _selectDate(context),
                icon: const Icon(Icons.calendar_today, size: 18),
                label: Text(dateText),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  foregroundColor: _selectedDueDate == null
                      ? Colors.grey.shade700
                      : primaryColor,
                  side: BorderSide(
                    color: _selectedDueDate == null
                        ? Colors.grey.shade400
                        : primaryColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Picker Waktu
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _selectTime(context),
                icon: const Icon(Icons.access_time, size: 18),
                label: Text(timeText),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  foregroundColor: _selectedTime == null
                      ? Colors.grey.shade700
                      : primaryColor,
                  side: BorderSide(
                    color: _selectedTime == null
                        ? Colors.grey.shade400
                        : primaryColor,
                  ),
                ),
              ),
            ),
          ],
        ),
        // Tombol Reset
        if (_selectedDueDate != null || _selectedTime != null)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              icon: const Icon(Icons.close, size: 16),
              label: const Text('Hapus Batas Waktu'),
              onPressed: () {
                setState(() {
                  _selectedDueDate = null;
                  _selectedTime = null;
                });
              },
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Quest')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. INPUT JUDUL QUEST
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Judul Quest (Wajib)',
                  hintText: 'Misal: Belajar Isar Database',
                  prefixIcon: Icon(Icons.flag),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul Quest tidak boleh kosong.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // 2. INPUT DESKRIPSI
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi Detail Quest',
                  hintText: 'Apa saja langkah yang harus diselesaikan?',
                  prefixIcon: Icon(Icons.subject),
                ),
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi Quest tidak boleh kosong.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // 3. DROPDOWN KATEGORI
              const Text(
                'Kategori Quest',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<TaskCategory>(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.category),
                  fillColor: Colors.grey.shade100,
                ),
                value: _selectedCategory,
                items: TaskCategory.values.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category.name.toUpperCase()),
                  );
                }).toList(),
                onChanged: (TaskCategory? newValue) {
                  if (newValue != null) {
                    setState(() {
                      _selectedCategory = newValue;
                    });
                  }
                },
              ),
              const SizedBox(height: 30),

              // 4. SLIDER KESULITAN
              _buildDifficultySlider(),
              const SizedBox(height: 20),

              // 5. SLIDER REWARD POINT
              _buildRewardSlider(),
              const SizedBox(height: 30),

              // 6. DATE & TIME PICKER
              _buildDateTimePicker(),
              const SizedBox(height: 40),

              // 7. TOMBOL SIMPAN
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _updateQuest,
                  icon: const Icon(Icons.save, color: Colors.white),
                  label: const Text(
                    'SIMPAN PERUBAHAN',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

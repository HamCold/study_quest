// lib/ui/create_task_screen.dart

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../db/isar_service.dart';
import '../main.dart' hide isarService;
import '../models/task.dart';

class CreateTaskScreen extends StatefulWidget {
  const CreateTaskScreen({super.key});

  @override
  State<CreateTaskScreen> createState() => _CreateTaskScreenState();
}

class _CreateTaskScreenState extends State<CreateTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers untuk input teks
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final IsarService isarService = IsarService();

  // State untuk nilai-nilai form
  TaskCategory _selectedCategory = TaskCategory.study;
  TaskDifficulty _selectedDifficulty = TaskDifficulty.medium;
  int _rewardPoints = 50;

  // State untuk Due Date
  DateTime? _selectedDueDate;
  TimeOfDay? _selectedTime;

  // --- Fungsi Pembantu ---

  // Fungsi untuk menampilkan Date Picker
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      locale: const Locale('id', 'ID'), // Gunakan locale Indonesia
    );
    if (pickedDate != null) {
      setState(() {
        _selectedDueDate = pickedDate;
      });
      // Jika waktu belum dipilih, buka Time Picker secara otomatis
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
    if (_selectedDueDate == null || _selectedTime == null) {
      return _selectedDueDate; // Jika hanya tanggal yang dipilih, kembalikan tanggal
    }

    return DateTime(
      _selectedDueDate!.year,
      _selectedDueDate!.month,
      _selectedDueDate!.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );
  }

  // Fungsi untuk menyimpan Quest
  void _saveQuest() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final Task newTask = Task(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        category: _selectedCategory,
        difficulty: _selectedDifficulty,
        rewardPoints: _rewardPoints,
        createdAt: DateTime.now(), // Waktu dibuat
        dueDate: _combineDateTime(),
        // status dan completedAt akan diisi secara default
      );

      // Simpan ke database
      await isarService.saveTask(newTask);

      // Tampilkan Notifikasi dan Kembali
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Quest Baru Berhasil Dibuat!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  // --- Widget Pembantu ---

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
          divisions: 38, // (200-10)/5 = 38 steps
          activeColor: accentColor,
          inactiveColor: Colors.grey.shade300,
          label: '$_rewardPoints Pts',
          onChanged: (double value) {
            setState(() {
              _rewardPoints =
                  (value / 5).round() * 5; // Bulatkan ke kelipatan 5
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
                onPressed: _selectedDueDate == null
                    ? null
                    : () => _selectTime(
                        context,
                      ), // Waktu hanya bisa dipilih jika tanggal sudah ada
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
      appBar: AppBar(title: const Text('Quest Baru')),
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
                  onPressed: _saveQuest,
                  icon: const Icon(Icons.add_task, color: Colors.white),
                  label: const Text(
                    'START QUEST',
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

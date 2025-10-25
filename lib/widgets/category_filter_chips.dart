// lib/widgets/category_filter_chips.dart

import 'package:flutter/material.dart';
import '../models/task.dart';
import '../main.dart'; // Import main.dart untuk akses primaryColor

// Notifier global untuk state filter (null = All)
final ValueNotifier<TaskCategory?> selectedCategoryNotifier = ValueNotifier(
  null,
);

class CategoryFilterChips extends StatelessWidget {
  const CategoryFilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder mendengarkan perubahan pada notifier
    return ValueListenableBuilder<TaskCategory?>(
      valueListenable: selectedCategoryNotifier,
      builder: (context, currentCategory, child) {
        final List<TaskCategory?> categories = [
          null,
          ...TaskCategory.values, // Menyebar semua nilai TaskCategory di sini
        ];

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: categories.map((category) {
              final isSelected = category == currentCategory;

              final label = category == null
                  ? 'ALL QUESTS'
                  : category.name.toUpperCase();

              return Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: ChoiceChip(
                  label: Text(label),
                  selected: isSelected,

                  // --- PERUBAHAN DESAIN DI SINI ---
                  // Menggunakan MaterialStateProperty untuk styling yang lebih baik
                  selectedColor: primaryColor, // Gunakan warna utama aplikasi
                  backgroundColor: Colors.grey.shade200,

                  // Terapkan border saat tidak dipilih untuk tampilan lebih jelas
                  side: isSelected
                      ? BorderSide.none
                      : BorderSide(color: Colors.grey.shade400, width: 1),

                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    fontSize: 13,
                  ),

                  // -------------------------------
                  onSelected: (selected) {
                    // Update notifier
                    selectedCategoryNotifier.value = selected ? category : null;
                  },
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

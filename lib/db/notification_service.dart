// lib/services/notification_service.dart

import 'dart:ui';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:intl/intl.dart';
import '../models/task.dart';

class NotificationService {
  // Channel Key (Wajib didaftarkan di main.dart)
  static const String channelKey = 'task_reminder_channel';
  static const String channelName = 'Task Reminders';
  static const String channelDescription = 'Notifications for task due dates';

  // ID Notifikasi: Gunakan ID Isar Tugas agar mudah dibatalkan
  static int getNotificationId(int taskId) => taskId;

  // 1. Inisialisasi (Dipanggil di main.dart)
  static Future<void> initialize() async {
    AwesomeNotifications().initialize(
      // null untuk menggunakan ikon default aplikasi
      null,
      [
        NotificationChannel(
          channelKey: channelKey,
          channelName: channelName,
          channelDescription: channelDescription,
          defaultColor: const Color(0xFF9D50DD),
          importance: NotificationImportance.High,
          channelShowBadge: true,
        ),
      ],
      debug: true,
    );
  }

  // 2. Jadwalkan Notifikasi (Dipanggil saat Task dibuat/diubah)
  static Future<void> scheduleTaskNotification(Task task) async {
    // 1. Batalkan notifikasi lama (jika ada) untuk task yang sama
    await cancelNotification(task.id);

    // 2. Cek apakah ada dueDate dan apakah sudah lewat
    if (task.dueDate == null || task.dueDate!.isBefore(DateTime.now())) {
      return;
    }

    // 3. Hitung waktu pengingat (misalnya, 30 menit sebelum due date)
    DateTime scheduledTime = task.dueDate!.subtract(
      const Duration(minutes: 30),
    );

    // Jika waktu pengingat sudah lewat, jangan jadwalkan
    if (scheduledTime.isBefore(DateTime.now())) {
      // Coba jadwalkan tepat waktu jika waktu pengingat 30 menit sudah lewat
      scheduledTime = task.dueDate!;
      if (scheduledTime.isBefore(DateTime.now())) {
        return; // Benar-benar sudah lewat
      }
    }

    // Format waktu untuk judul notifikasi
    final timeFormat = DateFormat('EEEE, HH:mm', 'id'); // Contoh: Senin, 14:30

    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: getNotificationId(task.id), // ID unik
        channelKey: channelKey,
        title: '⏰ Pengingat Tugas: ${task.title}',
        body:
            'Tugas ini akan jatuh tempo pada ${timeFormat.format(task.dueDate!)}.\nReward: ${task.rewardPoints} Poin!',
        notificationLayout: NotificationLayout.Default,
        payload: {'taskId': task.id.toString()}, // Payload untuk menangani klik
      ),
      schedule: NotificationCalendar(
        year: scheduledTime.year,
        month: scheduledTime.month,
        day: scheduledTime.day,
        hour: scheduledTime.hour,
        minute: scheduledTime.minute,
        second: 0,
        millisecond: 0,
        repeats: false,
        // Atur timezone sesuai dengan lokal perangkat
        timeZone: await AwesomeNotifications().getLocalTimeZoneIdentifier(),
      ),
    );

    print('Notifikasi untuk Task ${task.id} dijadwalkan pada $scheduledTime');
  }

  // 3. Batalkan Notifikasi (Dipanggil saat Task selesai atau dihapus)
  static Future<void> cancelNotification(int taskId) async {
    await AwesomeNotifications().cancel(getNotificationId(taskId));
    print('Notifikasi untuk Task $taskId dibatalkan.');
  }
}

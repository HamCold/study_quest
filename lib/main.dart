// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; // Import Baru
import 'package:intl/intl.dart';
import 'db/isar_service.dart';
import 'ui/history_screen.dart';
import 'ui/home_screen.dart';

// --- Global Theme & Service ---
const primaryColor = Color(0xFF1E88E5); // Biru (Blue 600)
const accentColor = Color(0xFFFFA726); // Oranye (Orange 400)
final isarService = IsarService();

// Atur format waktu untuk locale Indonesia
void setupLocalization() {
  Intl.defaultLocale = 'id';
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Setup locale (untuk intl)
  setupLocalization();

  // Inisialisasi Database dan Player Profile
  await isarService.openIsar();
  // Di sini Anda mungkin perlu memanggil initPlayerProfile atau sejenisnya jika belum ada
  // Karena isarService sudah punya logika inisialisasi di openIsar(), ini sudah cukup.

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Study Quest',
      theme: ThemeData(
        primaryColor: primaryColor,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blue,
          accentColor: accentColor,
        ),
        appBarTheme: const AppBarTheme(
          color: primaryColor,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        useMaterial3: true,
      ),
      // --- PENAMBAHAN LOKALISASI DI SINI ---
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''), // English
        Locale('id', 'ID'), // Indonesian
      ],
      // -------------------------------------
      home: const MainScreen(),
    );
  }
}

// Widget untuk bottom navigation
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    HistoryScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Quest Board',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: primaryColor,
        onTap: _onItemTapped,
      ),
    );
  }
}

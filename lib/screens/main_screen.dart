import 'package:flutter/material.dart';
import 'quran_list_screen.dart';
import 'about_screen.dart';
// Kita siapkan tempat untuk halaman List Quran dan About nanti
// Untuk sementara kita pakai placeholder Text dulu di dalam list _pages

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0; // Menyimpan status tab mana yang aktif (0 = Home, 1 = About)

  // Daftar Halaman yang akan ditampilkan
  // Nanti di Tahap 4 kita ganti Text ini dengan Class QuranList dan AboutPage
final List<Widget> _pages = [
    const QuranListScreen(), // Index 0: Menampilkan List Surat
    const AboutScreen(),     // Index 1: Menampilkan About
  ];
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], // Tampilkan halaman sesuai index yang dipilih
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Al-Quran',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'About',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        onTap: _onItemTapped, // Fungsi saat icon diklik
      ),
    );
  }
}
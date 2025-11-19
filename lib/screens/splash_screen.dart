import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart'; // Kita akan buat ini di langkah 2

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Timer: Tunggu 3 detik, lalu pindah ke LoginScreen
    Timer(const Duration(seconds: 3), () {
      // pushReplacement: Pindah halaman & hapus history (biar gak bisa di-back)
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background warna tema
      backgroundColor: Colors.teal, 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            // Icon Al-Quran (Pake icon buku dulu)
            Icon(
              Icons.menu_book_rounded,
              size: 100,
              color: Colors.white,
            ),
            SizedBox(height: 20),
            Text(
              "MyQuran Lite",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "UTS Pemrograman Mobile 2",
              style: TextStyle(color: Colors.white70),
            ),
            SizedBox(height: 50),
            // Loading indicator putar-putar
            CircularProgressIndicator(
              color: Colors.white,
            )
          ],
        ),
      ),
    );
  }
}
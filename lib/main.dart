import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug di pojok kanan atas
      title: 'MyQuran UTS',
      theme: ThemeData(
        // Kita pakai warna Teal (Hijau kebiruan) agar pas dengan tema Al-Quran
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      // Sementara kita arahkan ke halaman test dulu
      home: const SplashScreen(),
       
    );
  }
}

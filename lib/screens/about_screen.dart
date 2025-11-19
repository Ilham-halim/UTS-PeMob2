import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Aplikasi"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Foto Profil (Placeholder icon besar)
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.teal,
              child: Icon(Icons.person, size: 80, color: Colors.white),
            ),
            const SizedBox(height: 20),
            
            // Info Nama & NPM
            const Text(
              "Ilham Halim", // GANTI DENGAN NAMA ASLI
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "NPM: 23552011266", // GANTI DENGAN NPM ASLI
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            
            const SizedBox(height: 40),
            
            // Info Copyright (Sesuai Poin G)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.teal)
              ),
              child: const Column(
                children: [
                  Text("Aplikasi MyQuran Lite"),
                  Text("Dibuat menggunakan Flutter & Library 'quran'"),
                  SizedBox(height: 10),
                  Text(
                    "© 2025 Copyright by MuhammadIlhamAbdulhalim_23552011266", // Ganti juga disini
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
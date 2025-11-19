import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran; // Import library quran

class QuranListScreen extends StatelessWidget {
  const QuranListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Surat"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        // Poin E: Menggunakan ListView
        child: ListView.builder(
          itemCount: quran.totalSurahCount, // Mengambil total surat (114)
          itemBuilder: (context, index) {
            // Index dimulai dari 0, sedangkan surat mulai dari 1
            int surahNumber = index + 1;

            return Card(
              elevation: 2, // Memberi efek bayangan
              margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
              child: ListTile(
                // Nomor Surat di sebelah kiri (Leading)
                leading: CircleAvatar(
                  backgroundColor: Colors.teal,
                  child: Text(
                    "$surahNumber",
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                // Nama Surat (Latin)
                title: Text(
                  quran.getSurahName(surahNumber),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                // Arti Surat / Jumlah Ayat
                subtitle: Text(
                  "${quran.getPlaceOfRevelation(surahNumber)} • ${quran.getVerseCount(surahNumber)} Ayat",
                ),
                // Nama Surat (Arab) di sebelah kanan (Trailing)
                trailing: Text(
                  quran.getSurahNameArabic(surahNumber),
                  style: const TextStyle(
                    fontFamily:
                        'Amiri', // Font default flutter untuk arab biasanya sudah aman
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                onTap: () {
                  // Nanti bisa ditambahkan fitur baca detail di sini
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Membuka surat ${quran.getSurahName(surahNumber)}",
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

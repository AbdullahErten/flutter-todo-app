import 'package:flutter/material.dart';

// --- DETAY SAYFASI ---
// Bu yeni bir ekran. Buraya "tiklananUrun" adında bir veri gelecek.
class DetaySayfasi extends StatelessWidget {
  // 1. KAPIDA BEKLEYEN DEĞİŞKEN
  final String tiklananUrun;

  // 2. KAPI (Constructor): Bu sayfa açılırken veri gelmek ZORUNDA (required)
  const DetaySayfasi({super.key, required this.tiklananUrun});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ürün Detayı"),
        backgroundColor: Colors.purple[100], // Farklı olsun diye mor yaptık
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Seçilen Ürün:",
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),

            // İşte ana sayfadan gelen veriyi burada gösteriyoruz!
            Text(
              tiklananUrun,
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                // Geri dönme komutu: "Pop" (En üstteki tabağı kaldır at)
                Navigator.pop(context);
              },
              child: const Text("Geri Dön"),
            ),
          ],
        ),
      ),
    );
  }
}

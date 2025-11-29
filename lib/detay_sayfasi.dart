import 'package:flutter/material.dart';
import 'models/todo.dart'; // Todo modelini tanımak zorunda!

class DetaySayfasi extends StatelessWidget {
  // ARTIK SADECE İSİM DEĞİL, TÜM GÖREVİ İSTİYORUZ
  final Todo tiklananGorev;

  const DetaySayfasi({super.key, required this.tiklananGorev});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Görev Detayı"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. BAŞLIK
            Text(
              tiklananGorev.title,
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // 2. DURUM (Yapıldı mı?)
            // Checkbox işaretliyse "Tamamlandı", değilse "Yapılacak" yazar
            Text(
              tiklananGorev.isCompleted
                  ? "DURUM: Tamamlandı ✅"
                  : "DURUM: Yapılacak ⏳",
              style: TextStyle(
                fontSize: 20,
                color: tiklananGorev.isCompleted ? Colors.green : Colors.red,
              ),
            ),

            const SizedBox(height: 20),

            // 3. ID (Mühendislik Detayı)
            Text(
              "ID: ${tiklananGorev.id}",
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {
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

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert'; // JSON işlemleri için şart
import 'detay_sayfasi.dart';
// DÜZELTME 1: En garanti import şekli budur (Dosya yolunu gösteriyoruz)
import 'models/todo.dart';
// Eğer detay sayfası varsa onu da ekle, yoksa bu satırı sil:
// import 'detay_sayfasi.dart';

void main() {
  runApp(const MaterialApp(home: TodoApp()));
}

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  TextEditingController t1 = TextEditingController();
  List<Todo> todoListesi = [];

  @override
  void initState() {
    super.initState();
    verileriOku();
  }

  // --- KAYDETME VE OKUMA (AYNI) ---
  Future<void> verileriKaydet() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String jsonVerisi = jsonEncode(todoListesi.map((e) => e.toMap()).toList());
    await prefs.setString('todo_json', jsonVerisi);
  }

  Future<void> verileriOku() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? jsonVerisi = prefs.getString('todo_json');
    if (jsonVerisi != null) {
      List<dynamic> hamListe = jsonDecode(jsonVerisi);
      setState(() {
        todoListesi = hamListe.map((e) => Todo.fromMap(e)).toList();
      });
    }
  }

  // --- SİLME (AYNI) ---
  void elemanSil(int index) {
    setState(() {
      todoListesi.removeAt(index);
      verileriKaydet();
    });
  }

  // --- [YENİ] PENCERE AÇAN FONKSİYON ---
  // Bu fonksiyon çağrılınca ekrana gri bir perde iner ve kutucuk açılır.
  void pencereAc() {
    t1.clear(); // Her açılışta temiz olsun

    showDialog(
      context: context,
      barrierDismissible:
          false, // Boşluğa tıklayınca kapanmasın (İlla butona bas)
      builder: (context) {
        return AlertDialog(
          title: const Text("Yeni Görev Ekle"),

          // Pencerenin İçeriği
          content: TextField(
            controller: t1,
            autofocus: true, // Klavye otomatik açılsın
            decoration: const InputDecoration(
              hintText: "Ne yapacaksın?",
              icon: Icon(Icons.assignment),
            ),
          ),

          // Pencerenin Butonları
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context), // İptal
              child: const Text("İptal", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                if (t1.text.isEmpty) return; // Boşsa işlem yapma

                setState(() {
                  // Nesne Üretimi
                  Todo yeniGorev = Todo(
                    id: DateTime.now().toString(),
                    title: t1.text,
                    isCompleted: false,
                  );
                  todoListesi.add(yeniGorev);
                  verileriKaydet(); // Ve Diske Yaz!
                });

                Navigator.pop(context); // Pencereyi Kapat
              },
              child: const Text("Ekle"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gelişmiş Todo"),
        backgroundColor: Colors.orange,
      ),

      // --- İŞTE O MEŞHUR YUVARLAK BUTON ---
      floatingActionButton: FloatingActionButton(
        onPressed: pencereAc, // Tıklayınca pencereAc fonksiyonu çalışsın
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          // BURADAKİ ESKİ TEXTFIELD ARTIK YOK!
          Expanded(
            // Liste boşsa kullanıcıya mesaj verelim
            child: todoListesi.isEmpty
                ? const Center(child: Text("Hiç görev yok! Hadi ekle 🎉"))
                : ListView.builder(
                    itemCount: todoListesi.length,
                    itemBuilder: (context, index) {
                      Todo siradakiGorev = todoListesi[index];

                      // --- DISMISSIBLE (AYNI KODLAR) ---
                      return Dismissible(
                        key: Key(siradakiGorev.id),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(
                            Icons.delete,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        direction: DismissDirection.endToStart,
                        onDismissed: (direction) {
                          elemanSil(index);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("${siradakiGorev.title} silindi"),
                            ),
                          );
                        },
                        child: Card(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 5,
                          ),
                          child: ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetaySayfasi(
                                    tiklananGorev: siradakiGorev,
                                  ),
                                ),
                              );
                            },
                            title: Text(
                              siradakiGorev.title,
                              style: GoogleFonts.caveat(
                                fontSize: 24,
                                decoration: siradakiGorev.isCompleted
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: siradakiGorev.isCompleted
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                            ),
                            leading: Checkbox(
                              value: siradakiGorev.isCompleted,
                              onChanged: (bool? veri) {
                                setState(() {
                                  siradakiGorev.isCompleted = veri!;
                                  verileriKaydet();
                                });
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

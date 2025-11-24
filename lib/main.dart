import 'package:flutter/material.dart';
import 'detay_sayfasi.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MaterialApp(home: TodoApp()));
}

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  // 1. KUMANDAYI TANIMLA
  // Bu nesne, Text kutusunun içindeki yazıyı tutar.
  TextEditingController t1 = TextEditingController();

  // 2. LİSTE TANIMLA
  // Yapılacakları bu sepette biriktireceğiz.
  List<String> alisverisListesi = [];

  @override
  void initState() {
    super.initState();
    // Uygulama başlarken hafızadaki listeyi yükle!
    verileriOku();
  }

  // 3. EKLEME FONKSİYONU
  void elemanEkle() {
    setState(() {
      // Kumandanın içindeki yazıyı (.text) al, listeye ekle
      alisverisListesi.add(t1.text);

      // Ekleme bitince kutuyu temizle
      t1.clear();

      verileriKaydet();
    });
  }

  // 4. Silme FONKSİYONU
  void elemanSil(int index) {
    setState(() {
      alisverisListesi.removeAt(index);

      verileriKaydet();
    });
  }

  // --- VERİLERİ TELEFONA KAYDET ---
  // Bu fonksiyon listeyi telefonun kalıcı hafızasına yazar.
  Future<void> verileriKaydet() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('todoListesi', alisverisListesi);
  }

  // --- VERİLERİ TELEFONDAN OKU ---
  // Bu fonksiyon uygulama açılınca çalışır, eski listeyi geri getirir.
  Future<void> verileriOku() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String>? kaydedilenListe = prefs.getStringList('todoListesi');

    if (kaydedilenListe != null) {
      setState(() {
        alisverisListesi = kaydedilenListe;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Alışveriş Listesi"),
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          // --- VERİ GİRİŞ ALANI ---
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextField(
              controller: t1, // Kumandayı kutuya bağladık!
              decoration: const InputDecoration(
                hintText: "Ne alacaksın?", // Silik ipucu yazısı
                border: OutlineInputBorder(), // Çerçeve
              ),
            ),
          ),

          // --- EKLEME BUTONU ---
          ElevatedButton(
            onPressed: elemanEkle, // Fonksiyonu çağır
            child: const Text("Listeye Ekle"),
          ),

          // --- LİSTE GÖSTERİM ALANI ---
          Expanded(
            // Expanded: "Ekranda kalan boş yerin tamamını bana ver" demektir.
            child: ListView.builder(
              // itemCount: Listede kaç eleman varsa o kadar kutu çizeceğim diyor.
              itemCount: alisverisListesi.length,

              // itemBuilder: Bu bir FABRİKADIR. Her eleman için tek tek çalışır.
              // context: Standart bilgi.
              // index: O an kaçıncı elemanı çiziyoruz? (0, 1, 2...)
              itemBuilder: (context, index) {
                // return: Her bir satır için ne çizeyim?
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 5,
                  ),
                  child: ListTile(
                    // --- TIKLAMA ÖZELLİĞİ (YENİ) ---
                    onTap: () {
                      // Navigator.push: Yeni sayfayı eskisinin üstüne İT (Push)
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          // Hangi sayfaya gidiyoruz? -> DetaySayfasi
                          // Yanımıza ne alıyoruz? -> O sıradaki ürünün ismini
                          builder: (context) => DetaySayfasi(
                            tiklananUrun: alisverisListesi[index],
                          ),
                        ),
                      );
                    },
                    // -------------------------------
                    leading: CircleAvatar(
                      backgroundColor: Colors.orange.shade100,
                      child: Text(
                        "${index + 1}",
                      ), // Sıra numarası (0'dan başladığı için +1 ekledik)
                    ),
                    title: Text(
                      alisverisListesi[index], // Listeden o sıradaki elemanı alıp yazıyoruz
                      style: GoogleFonts.caveat(
                        // Veya .lato, .roboto, .pacifico deneyebilirsin
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        // Fonksiyona o anki kutunun numarasını (index) gönderiyoruz
                        elemanSil(index);
                      },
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

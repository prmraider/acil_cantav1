import 'package:flutter/material.dart';

class StartTriyajSayfasi extends StatefulWidget {
  final String baslangicGrubu;
  const StartTriyajSayfasi({super.key, this.baslangicGrubu = 'Yetişkin'});

  @override
  State<StartTriyajSayfasi> createState() => _StartTriyajSayfasiState();
}

class _StartTriyajSayfasiState extends State<StartTriyajSayfasi> {
  late String _seciliGrup; // 'Yetişkin' (START), 'Çocuk' (JumpSTART)

  @override
  void initState() {
    super.initState();
    _seciliGrup = widget.baslangicGrubu;
  }

  @override
  Widget build(BuildContext context) {
    final bool isCocuk = _seciliGrup == 'Çocuk';

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text(
          isCocuk ? 'JumpSTART Pediatrik Triyaj' : 'START Triyaj Algoritması',
        ),
        backgroundColor: const Color(0xFF37474F),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildGrupSecici(),
          const SizedBox(height: 12),
          _buildTriyajAciklama(),
          const SizedBox(height: 12),

          // Basamak 1: Yürüyebilme
          _buildTriyajAdimi(
            no: '1',
            baslik: 'YÜRÜYEBİLİYOR MU?',
            soru: 'Olay yerinde "Yürüyebilenler güvenli alana gelsin" komutu verin.',
            sonuc: 'Yürüyorsa -> YEŞİL KOD (HAFİF / AYAKTA HASTA)',
            renk: Colors.greenAccent,
            kodRengi: const Color(0xFF2E7D32),
          ),
          _buildAsagiOk(),

          // Basamak 2: Solunum
          _buildTriyajAdimi(
            no: '2',
            baslik: isCocuk
                ? 'SOLUNUM KONTROLÜ (JumpSTART)'
                : 'SOLUNUM VAR MI? (SS ÖLÇÜMÜ)',
            soru: isCocuk
                ? '• Solunum yoksa hava yolunu açın. Solunum gelmezse nabız kontrolü yapın.\n  -> Nabız varsa 5 KURTARICI SOLUK verin. Solunum başlarsa KIRMIZI, başlamazsa SİYAH.\n• Solunum hızı: < 15 veya > 45 /dk ise -> KIRMIZI'
                : '• Solunum yoksa hava yolunu açın (pozisyon verin).\n  -> Halen solumuyorsa: SİYAH KOD (ÖLÜ / EXPECTANT)\n  -> Solunum başladıysa: KIRMIZI KOD (ACİL)\n• Solunum sayısı > 30 /dk ise: KIRMIZI KOD',
            sonuc: isCocuk
                ? '15 - 45 /dk arası ise dolaşıma geçin'
                : '< 30 /dk ise dolaşım kontrolüne geçin',
            renk: Colors.redAccent,
            kodRengi: const Color(0xFFC62828),
          ),
          _buildAsagiOk(),

          // Basamak 3: Dolaşım
          _buildTriyajAdimi(
            no: '3',
            baslik: 'DOLAŞIM / RADYAL NABIZ KONTROLÜ',
            soru: '• Radyal nabız alınamıyor veya Kapiller Geri Dolum (KGD) > 2 saniye mi?',
            sonuc: 'EVET ise -> KIRMIZI KOD (Kanama kontrolü yapın)\nHAYIR ise -> Nörolojik basamağa geçin',
            renk: Colors.orangeAccent,
            kodRengi: const Color(0xFFEF6C00),
          ),
          _buildAsagiOk(),

          // Basamak 4: Nörolojik / Bilinç
          _buildTriyajAdimi(
            no: '4',
            baslik: 'BİLİNÇ / KOMUTLARA YANIT',
            soru: isCocuk
                ? '• AVPU: Ağrılı uyarana uygunsuz yanıt veriyor veya yanıtsız mı?'
                : '• Basit komutlara ("Gözünü aç, elimi sık") uyuyor mu?',
            sonuc: 'Komutlara UYAMIYOR ise -> KIRMIZI KOD (ACİL)\nKomutlara UYUYOR ise -> SARI KOD (GECİKEBİLİR)',
            renk: Colors.amberAccent,
            kodRengi: const Color(0xFFFBC02D),
          ),
          const SizedBox(height: 16),

          _buildRenkTablosu(),
        ],
      ),
    );
  }

  Widget _buildGrupSecici() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: () => setState(() => _seciliGrup = 'Yetişkin'),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(
                  color: _seciliGrup == 'Yetişkin'
                      ? const Color(0xFF1565C0)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.person, color: Colors.white, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Yetişkin (START)',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: InkWell(
              onTap: () => setState(() => _seciliGrup = 'Çocuk'),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(
                  color: _seciliGrup == 'Çocuk'
                      ? const Color(0xFFE91E63)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.child_care, color: Colors.white, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Çocuk (JumpSTART)',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTriyajAciklama() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF263238),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Row(
        children: [
          Icon(Icons.timer, color: Colors.cyanAccent, size: 22),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              '30 SANİYE KURALI: Her kazazedeye en fazla 30 saniye ayrılır. Yalnızca hava yolu açma ve masif kanamaya bası müdahalesi yapılır.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12.5,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTriyajAdimi({
    required String no,
    required String baslik,
    required String soru,
    required String sonuc,
    required Color renk,
    required Color kodRengi,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: renk, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 13,
                backgroundColor: renk,
                child: Text(
                  no,
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  baslik,
                  style: TextStyle(
                    color: renk,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            soru,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kodRengi.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: kodRengi),
            ),
            child: Text(
              sonuc,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRenkTablosu() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Column(
        children: [
          Row(
            children: [
              Icon(Icons.circle, color: Colors.red, size: 14),
              SizedBox(width: 6),
              Text(
                'KIRMIZI: Birincil Acil (Hemen Nakil)',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.circle, color: Colors.amber, size: 14),
              SizedBox(width: 6),
              Text(
                'SARI: İkincil Öncelik (Gecikebilir)',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.circle, color: Colors.green, size: 14),
              SizedBox(width: 6),
              Text(
                'YEŞİL: Üçüncül Öncelik (Ayakta Hasta)',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.circle, color: Colors.grey, size: 14),
              SizedBox(width: 6),
              Text(
                'SİYAH: Ölü / Yaşam Belirtisi Yok',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAsagiOk() => const Padding(
    padding: EdgeInsets.symmetric(vertical: 2),
    child: Center(
      child: Icon(Icons.arrow_downward, color: Colors.white54, size: 20),
    ),
  );
}

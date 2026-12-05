import 'package:flutter/material.dart';

class PediatrikAtesFebrilNobetSayfasi extends StatefulWidget {
  const PediatrikAtesFebrilNobetSayfasi({super.key});

  @override
  State<PediatrikAtesFebrilNobetSayfasi> createState() =>
      _PediatrikAtesFebrilNobetSayfasiState();
}

class _PediatrikAtesFebrilNobetSayfasiState
    extends State<PediatrikAtesFebrilNobetSayfasi> {
  int _secim = 0; // 1: Yüksek Ateş (Sol), 2: Febril Konvülziyon (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Pediatrik Ateş & Febril Nöbet'),
        backgroundColor: const Color(0xFFD81B60),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: '1. Pediatrik Değerlendirme Üçgeni (PAT)',
            detay:
                '• Görünüm: Tonus, çevreyle etkileşim, bakış ve ağlama kalitesi.\n'
                '• Solunum İşi: Çekilmeler, burun kanadı solunumu, inleme var mı?\n'
                '• Cilt Dolaşımı: Solukluk, alacalı (kutis marmorata) görünüm, peteşi/purpura döküntüleri (Menenjit şüphesi) kontrol edin.',
            renk: Colors.pinkAccent,
            ikon: Icons.child_care,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Klinik Durumu Belirle'),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secim = 1),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _secim == 1
                          ? const Color(0xFFAD1457)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 1 ? Colors.pinkAccent : Colors.white30,
                        width: 2,
                      ),
                    ),
                    child: const Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                              size: 18,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'SOL',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Yüksek Ateş',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Ateş Düşürme',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secim = 2),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _secim == 2
                          ? const Color(0xFFC2185B)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 2
                            ? Colors.purpleAccent
                            : Colors.white30,
                        width: 2,
                      ),
                    ),
                    child: const Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'SAĞ',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 18,
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Febril Nöbet',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Havale / Kasılma',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          if (_secim == 1) _buildAtesTedavi(),
          if (_secim == 2) _buildFebrilNobetTedavi(),
          if (_secim == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  '↳ Tedavi görmek için yukarıdaki sol veya sağ kartı seçin',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ),
            ),

          const SizedBox(height: 16),
          _buildOnemliNot(
            'Ateşli çocuğa alkol veya sirkeli su sürmeyin; buz banyosu yaptırmayın (cilt damarları büzüşerek iç sıcaklığı artırır ve titremeyle ateşi yükseltir).',
          ),
        ],
      ),
    );
  }

  Widget _buildAtesTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.pinkAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ÇOCUKTA ATEŞ YÖNETİMİ (> 38°C)',
            style: TextStyle(
              color: Colors.pinkAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. FİZİKSEL ÖNLEMLER:\n'
            '   • Fazla kıyafetleri çıkarın, odayı havalandırın.\n'
            '   • Ilık su (29-32°C) ile ıslatılmış bezle boyun, koltuk altı ve kasıklara pansuman yapın.\n\n'
            '2. ANTİPİRETİK İLAÇLAR (Bilinç açıksa oral):\n'
            '   • PARASETAMOL: 10 - 15 mg/kg oral veya IV yavaş (4-6 saatte bir).\n'
            '   • İBUPROFEN: 5 - 10 mg/kg oral (> 6 ay üstü çocuklarda).\n'
            '   • ASPİRİN KESİNLİKLE VERİLMEZ (Reye Sendromu riski!).',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildFebrilNobetTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purpleAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'FEBRİL KONVÜLZİYON (ATEŞLİ HAVALE) PROTOKOLÜ',
            style: TextStyle(
              color: Colors.purpleAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. AKUT MÜDAHALE (Genellikle 6 ay - 5 yaş arası):\n'
            '   • Çocuğu yan yatırın (aspirasyonu önleyin).\n'
            '   • Ağzına kaşık/parmak sokmayın, kasılmaları zorla durdurmayın.\n'
            '   • Oksijen verin, kan şekerini hemen ölçün.\n\n'
            '2. NÖBET > 5 DAKİKA SÜRERSE (MEDİKAL TEDAVİ):\n'
            '   • DAMAR YOLU YOKSA: İntranazal veya Bukkal MİDAZOLAM 0.2 mg/kg (Maks: 5 mg) veya Rektal DİAZEPAM 0.5 mg/kg.\n'
            '   • DAMAR YOLU VARSA: DİAZEPAM 0.2 - 0.3 mg/kg IV yavaş puşe.\n\n'
            '3. Nöbet durduktan sonra ateşi ılık uygulama ve parasetamol ile düşürün.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildAkisKutusu({
    required String metin,
    required String detay,
    required Color renk,
    required IconData ikon,
  }) => Container(
    width: double.infinity,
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
            Icon(ikon, color: renk, size: 22),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                metin,
                style: TextStyle(
                  color: renk,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const Divider(color: Colors.white24, height: 16),
        Text(
          detay,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13.5,
            height: 1.4,
          ),
        ),
      ],
    ),
  );

  Widget _buildKararKutusu(String metin) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 12),
    decoration: BoxDecoration(
      color: const Color(0xFF263238),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.cyanAccent, width: 1.5),
    ),
    child: Center(
      child: Text(
        metin,
        style: const TextStyle(
          color: Colors.cyanAccent,
          fontSize: 14.5,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );

  Widget _buildAsagiOk() => const Padding(
    padding: EdgeInsets.symmetric(vertical: 3),
    child: Center(
      child: Icon(Icons.arrow_downward, color: Colors.white54, size: 22),
    ),
  );

  Widget _buildNakilBanner() => Container(
    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
    decoration: BoxDecoration(
      color: const Color(0xFFB71C1C),
      borderRadius: BorderRadius.circular(8),
    ),
    child: const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.local_hospital, color: Colors.white, size: 18),
        SizedBox(width: 8),
        Text(
          'HER AŞAMADA HASTANEYE NAKİL',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13,
            letterSpacing: 1.1,
          ),
        ),
      ],
    ),
  );

  Widget _buildOnemliNot(String metin) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: const Color(0xFF2E1C0C),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.pinkAccent),
    ),
    child: Center(
      child: Text(
        metin,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.pinkAccent,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

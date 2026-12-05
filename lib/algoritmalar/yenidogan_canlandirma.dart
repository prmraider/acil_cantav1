import 'package:flutter/material.dart';

class YenidoganCanlandirmaSayfasi extends StatefulWidget {
  const YenidoganCanlandirmaSayfasi({super.key});

  @override
  State<YenidoganCanlandirmaSayfasi> createState() =>
      _YenidoganCanlandirmaSayfasiState();
}

class _YenidoganCanlandirmaSayfasiState
    extends State<YenidoganCanlandirmaSayfasi> {
  int _secim =
      0; // 1: Sol Ok (KH ≥ 60/dk), 2: Sağ Ok (KH < 60/dk - KPR & Adrenalin)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Yenidoğan Canlandırması (NRP)'),
        backgroundColor: const Color(0xFF6A1B9A),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: '1. Doğumda Hızlı Değerlendirme (3 Soru):\n• Term mi?  • Kas tonusu iyi mi?  • Ağlıyor/Nefes alıyor mu?',
            renk: Colors.purpleAccent,
            ikon: Icons.child_friendly,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Başlangıç Basamakları (30 Saniye):\n• Radyant ısıtıcı altında ısıt, kurula, hafifçe uyar.\n• Hava yoluna pozisyon ver ("koklama pozisyonu"), sekresyon varsa aspire et.',
            renk: Colors.indigoAccent,
            ikon: Icons.thermostat,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '3. Solunum Yok / Gasping veya Kalp Hızı < 100/dk ise:\n• Derhal PBV (Pozitif Basınçlı Ventilasyon) başla (40-60 soluk/dk).\n• SpO₂ probu sağ ele/el bileğine tak (preduktal).',
            renk: Colors.cyanAccent,
            ikon: Icons.air,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('30 Saniyelik Etkin PBV Sonrası Kalp Hızı (KH)'),
          const SizedBox(height: 12),

          // Sol / Sağ Karar Kartları
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secim = 1),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _secim == 1
                          ? const Color(0xFF2E7D32)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 1
                            ? Colors.greenAccent
                            : Colors.white30,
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
                          'KH ≥ 60 /dk',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'PBV & Gözlem',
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
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _secim == 2
                          ? const Color(0xFFB71C1C)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 2 ? Colors.redAccent : Colors.white30,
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
                          'KH < 60 /dk',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          '3:1 KPR & Adrenalin',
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
          if (_secim == 1) _buildKhYetmisUstuTedavi(),
          if (_secim == 2) _buildKhAltmisAltiTedavi(),
          if (_secim == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  '↳ Tedavi protokolünü görmek için yukarıdaki sol veya sağ kartı seçin',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ),
            ),

          const SizedBox(height: 16),
          _buildOnemliNot(
            'Yenidoğan canlandırmasında temel basamak göğüs masajı değil, etkin ventilasyondur!',
          ),
        ],
      ),
    );
  }

  Widget _buildKhYetmisUstuTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.greenAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'KALP HIZI ≥ 60 /DK YÖNETİMİ',
            style: TextStyle(
              color: Colors.greenAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '• Etkin PBV ventilasyonunu sürdürün (40 - 60 soluk/dk).\n'
            '• Kalp hızı 100/dk üzerine çıkarsa ve spontan solunum başlarsa PBV desteğini kademeli azaltın.\n'
            '• SpO₂ değerini doğum sonrası dakikaya göre titre edin (10. dakikada %85-95).\n'
            '• Göğüs masajına gerek yoktur.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildKhAltmisAltiTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.redAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'KALP HIZI < 60 /DK PROTOKOLÜ (KPR & İLAÇ)',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. Göğüs Kompresyonu Başla (3:1 Oranı):\n'
            '   • 3 göğüs basısı : 1 ventilasyon (Dakikada 90 bası, 30 soluk).\n'
            '   • İki başparmak tekniği ile sternumun alt 1/3\'üne, AP çapın 1/3\'ü kadar bası.\n\n'
            '2. Oksijeni %100\'e yükseltin.\n\n'
            '3. İlaç Tedavisi (Adrenalin):\n'
            '   • 60 saniyelik kaliteli KPR ve %100 O₂ ile PBV\'ye rağmen KH < 60 ise;\n'
            '   • ADRENALİN (1:10.000): 0.01 - 0.03 mg/kg (0.1 - 0.3 mL/kg) IV/IO.\n'
            '   • Yanıt yoksa her 3 - 5 dakikada bir tekrarlayın.\n\n'
            '4. Hipovolemi Şüphesi / Kan Kaybı:\n'
            '   • %0.9 NaCl (SF): 10 mL/kg yavaş IV infüzyon (5-10 dakikada).',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildAkisKutusu({
    required String metin,
    required Color renk,
    required IconData ikon,
  }) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    decoration: BoxDecoration(
      color: const Color(0xFF1E1E1E),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: renk, width: 1.5),
    ),
    child: Row(
      children: [
        Icon(ikon, color: renk, size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            metin,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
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
          fontSize: 14,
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
      border: Border.all(color: Colors.orangeAccent),
    ),
    child: Center(
      child: Text(
        metin,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.orangeAccent,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

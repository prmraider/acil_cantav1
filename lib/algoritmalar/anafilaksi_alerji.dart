import 'package:flutter/material.dart';

class AnafilaksiAlerjiSayfasi extends StatefulWidget {
  const AnafilaksiAlerjiSayfasi({super.key});

  @override
  State<AnafilaksiAlerjiSayfasi> createState() =>
      _AnafilaksiAlerjiSayfasiState();
}

class _AnafilaksiAlerjiSayfasiState extends State<AnafilaksiAlerjiSayfasi> {
  String _seciliGrup = 'Yetişkin';
  int _secim = 0; // 1: Hafif Alerji (Sol), 2: Şiddetli Anafilaksi (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Alerji ve Anafilaksi ($_seciliGrup)'),
        backgroundColor: const Color(0xFFC2185B),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildGrupSecici(),
          const SizedBox(height: 12),
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: '1. Maruziyeti Sonlandır ve Pozisyon Ver',
            detay:
                '• Alerjen maruziyetini derhal kesin (İlaç infüzyonunu durdurun, arı iğnesi varsa sıyırarak çıkarın).\n'
                '• Hastayı düz yatırın, bacakları kaldırın (Solunum sıkıntısı varsa yarı oturur).\n'
                '• Geri solumasız maske ile 10-15 L/dk O₂ verin.',
            renk: Colors.pinkAccent,
            ikon: Icons.cancel,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Klinik Tablo ve Organ Tutulumu'),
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
                          'Alerjik Reaksiyon',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Sadece Cilt / Kaşıntı',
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
                          'ANAFİLAKSİ',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Solunum / Dolaşım / Şok',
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
          if (_secim == 1) _buildHafifAlerjiTedavi(),
          if (_secim == 2) _buildAnafilaksiTedavi(),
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
            'Anafilakside ilk ve hayat kurtaran ilaç İNTRAMUSKÜLER ADRENALİN\'dir! Antihistaminik veya steroid gecikmeye neden olmamalıdır.',
          ),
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
              onTap: () => setState(() {
                _seciliGrup = 'Yetişkin';
                _secim = 0;
              }),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(
                  color: _seciliGrup == 'Yetişkin'
                      ? const Color(0xFF1565C0)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.person, color: Colors.white, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      'Yetişkin',
                      style: TextStyle(
                        color: _seciliGrup == 'Yetişkin'
                            ? Colors.white
                            : Colors.white60,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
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
              onTap: () => setState(() {
                _seciliGrup = 'Çocuk';
                _secim = 0;
              }),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(
                  color: _seciliGrup == 'Çocuk'
                      ? const Color(0xFFE91E63)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.child_care, color: Colors.white, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      'Çocuk',
                      style: TextStyle(
                        color: _seciliGrup == 'Çocuk'
                            ? Colors.white
                            : Colors.white60,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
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

  Widget _buildHafifAlerjiTedavi() {
    final bool isCocuk = _seciliGrup == 'Çocuk';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.pinkAccent, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_seciliGrup: LOKAL / HAFİF ALERJİK REAKSİYON',
            style: const TextStyle(
              color: Colors.pinkAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '• Sadece ürtiker, kızarıklık, kaşıntı var; solunum ve tansiyon normal:\n'
                      '1. ANTİHİSTAMİNİK: Feniramin (Avil) 1 mg/kg IV yavaş.\n'
                      '2. KORTİKOSTEROİD: Metilprednizolon 1 - 2 mg/kg IV.\n'
                      '3. Hastayı anafilaksi gelişimi açısından izleyin.'
                : '1. ANTİHİSTAMİNİK: Feniramin (Avil 45.5 mg) 1 ampul IV yavaş puşe.\n'
                      '2. KORTİKOSTEROİD: Metilprednizolon 40 - 80 mg IV yavaş puşe.\n'
                      '3. Hava yolu obstrüksiyonu ve hipotansiyon açısından takip edin.',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnafilaksiTedavi() {
    final bool isCocuk = _seciliGrup == 'Çocuk';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.redAccent, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_seciliGrup: ANAFİLAKSİ PROTOKOLÜ (ACİL)',
            style: const TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '1. ADRENALİN (1:1000 - 1 mg/mL) DERHAL UYGULAYIN:\n'
                      '   • Uyluğun anterolateraline (Vastus Lateralis) İNTRAMUSKÜLER (IM) uygulayın.\n'
                      '   • Doz: 0.01 mg/kg (0.01 mL/kg) IM (Maksimum tek doz: 0.3 mg).\n'
                      '   • Yanıt alınamazsa 5 - 15 dakikada bir tekrarlayın.\n\n'
                      '2. AGRESİF SIVI RESÜSİTASYONU:\n'
                      '   • Hipotansiyon / Şokta: %0.9 NaCl 20 mL/kg IV hızlı bolus.\n\n'
                      '3. İKİNCİL İLAÇLAR:\n'
                      '   • Bronkospazm varsa: Salbutamol 2.5-5 mg nebül.\n'
                      '   • Metilprednizolon: 1 - 2 mg/kg IV.\n'
                      '   • Feniramin: 1 mg/kg IV.'
                : '1. ADRENALİN (1:1000) DERHAL UYGULAYIN:\n'
                      '   • Uyluk ön-yan kısmından (IM) uygulayın.\n'
                      '   • YETİŞKİN DOZU: 0.5 mg (0.5 mL) IM.\n'
                      '   • Düzelme olmazsa 5 dakikada bir tekrarlayın (3 doza kadar).\n\n'
                      '2. SIVI YÜKLEMESİ (Distributif Şok):\n'
                      '   • 1000 - 2000 mL %0.9 NaCl (SF) hızlı IV infüzyon.\n\n'
                      '3. İKİNCİL İLAÇLAR (Adrenalin sonrası verilir):\n'
                      '   • Metilprednizolon: 1 - 2 mg/kg (80-120 mg) IV.\n'
                      '   • Feniramin: 1 ampul (45.5 mg) IV.\n'
                      '   • Bronkospazmda Salbutamol 5 mg nebül uygulayın.',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              height: 1.4,
            ),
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
          fontSize: 15,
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

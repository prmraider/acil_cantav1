import 'package:flutter/material.dart';

class NobetKonvulziyonSayfasi extends StatefulWidget {
  const NobetKonvulziyonSayfasi({super.key});

  @override
  State<NobetKonvulziyonSayfasi> createState() =>
      _NobetKonvulziyonSayfasiState();
}

class _NobetKonvulziyonSayfasiState extends State<NobetKonvulziyonSayfasi> {
  String _seciliGrup = 'Yetişkin';
  int _secim = 0; // 1: Nöbet Sonlandı / Postiktal (Sol), 2: Nöbet Devam Ediyor / Status (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Nöbet / Konvülziyon ($_seciliGrup)'),
        backgroundColor: const Color(0xFF00838F),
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
            metin: '1. Güvenlik ve Travma Koruması',
            detay:
                '• Hastayı engellemeye veya kasılmalarını zorla durdurmaya çalışmayın.\n'
                '• Başının altına yumuşak yastık/kıyafet koyun.\n'
                '• AĞZA KESİNLİKLE BİR ŞEY SOKMAYIN (kaşık, parmak, gazlı bez sokulmaz!).\n'
                '• Geri solumasız maske ile 5-10 L/dk O₂ verin.',
            renk: Colors.cyanAccent,
            ikon: Icons.security,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Kan Şekeri Ölçümü ve Damar Yolu',
            detay:
                '• Kan şekerine bakın (Glukoz < 60 mg/dL ise hemen Dekstroz verin).\n'
                '• Çocukta ateş ölçümü yapın (Febril konvülziyon kontrolü).\n'
                '• Damar yolunu açın (DAKŞ).',
            renk: Colors.indigoAccent,
            ikon: Icons.bloodtype,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Nöbet Aktivitesi Durumu'),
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
                          ? const Color(0xFF00695C)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 1 ? Colors.tealAccent : Colors.white30,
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
                          'Nöbet Sonlandı',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Postiktal Takip',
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
                          ? const Color(0xFFC62828)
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
                          'Nöbet Sürüyor',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          '> 5 dk / Status',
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
          if (_secim == 1) _buildPostiktalTedavi(),
          if (_secim == 2) _buildAktifNobetTedavi(),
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
            'Benzodiazepin uygulamasından sonra solunum depresyonuna karşı Balon-Valf-Maske hazır tutulmalıdır.',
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

  Widget _buildPostiktalTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.tealAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'POSTİKTAL DÖNEM YÖNETİMİ',
            style: TextStyle(
              color: Colors.tealAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '• Hastayı derhal İyileşme (Koma / Derlenme) Pozisyonuna alın.\n'
            '• Ağız içi sekresyonları nazikçe aspire edin.\n'
            '• Oksijenizasyonu ve vital bulguları izleyin.\n'
            '• Bilincin kademeli açılmasını takip edin, ek antikonvülzan yapmayın.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildAktifNobetTedavi() {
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
            '$_seciliGrup: AKTİF NÖBET / STATUS EPİLEPTİCUS PROTOKOLÜ',
            style: const TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '1. İNTRAVENÖZ ERİŞİM VARSA:\n'
                      '   • DİAZEPAM: 0.2 - 0.3 mg/kg IV yavaş puşe (Maks: 5 mg) veya\n'
                      '   • MİDAZOLAM: 0.1 - 0.2 mg/kg IV.\n\n'
                      '2. DAMAR YOLU YOKSA (Öncelikli Seçenek):\n'
                      '   • MİDAZOLAM (Bukkal veya İntranazal): 0.2 mg/kg (Maks: 5 mg) veya\n'
                      '   • DİAZEPAM Rektal Tüp: 0.5 mg/kg rektal.\n\n'
                      '3. Nöbet 5-10 dk içinde durmazsa dozu 1 kez tekrarlayın.'
                : '1. BİRİNCİ BASAMAK (Benzodiyazepin):\n'
                      '   • DİAZEPAM: 10 mg (0.2 mg/kg) IV yavaş puşe (etkiye göre titre edin, nöbet durunca durdurun).\n'
                      '   • Damar yolu yoksa MİDAZOLAM 10 mg IM veya 5 mg Bukkal/Nazal.\n\n'
                      '2. İKİNCİ BASAMAK (5 Dakika Sonra Nöbet Sürüyorsa):\n'
                      '   • Diazepam 5-10 mg IV tekrarlayın.\n'
                      '   • FENİTOİN (Epanutin): 15 - 20 mg/kg, 100-250 mL SF içinde 20-30 dakikada IV infüzyon (SKKM onayıyla).\n\n'
                      '3. GEBELİKTE NÖBET (Eklampsi):\n'
                      '   • 3. Trimester veya lohusa ise MAGNEZYUM SÜLFAT 4 g IV (%15-20) 10-15 dakikada infüzyon verilir!',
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

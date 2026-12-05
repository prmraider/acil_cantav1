import 'package:flutter/material.dart';

class CrushSendromuSayfasi extends StatefulWidget {
  const CrushSendromuSayfasi({super.key});

  @override
  State<CrushSendromuSayfasi> createState() => _CrushSendromuSayfasiState();
}

class _CrushSendromuSayfasiState extends State<CrushSendromuSayfasi> {
  String _seciliGrup = 'Yetişkin';
  int _secim = 0; // 1: Enkaz Altı / Kurtarma Öncesi (Sol), 2: Enkazdan Çıkarıldıktan Sonra (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Crush Sendromu ($_seciliGrup)'),
        backgroundColor: const Color(0xFF4E342E),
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
            metin: '1. Olay Yeri Güvenliği ve Erken Tanı',
            detay:
                '• Arama-kurtarma ekipleriyle koordineli çalışın.\n'
                '• 30 dakikadan uzun süren göçük, sıkışma veya bası durumlarında Crush Sendromunu öngörün.\n'
                '• Hastanın enkazdan kendi yürüyerek çıkmış olması Crush Sendromunu ekarte ettirmez!',
            renk: Colors.brown.shade300,
            ikon: Icons.security,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. KESİN KURAL: Potasyumsuz Sıvı Kullanımı',
            detay:
                '• Crush sendromunda en sık ve ölümcül komplikasyon HİPERPOTASEMİ\'dir.\n'
                '• Ringer Laktat veya potasyum içeren sıvılar KESİNLİKLE KULLANILMAZ!\n'
                '• Sadece %0.9 NaCl (İzotonik SF) kullanın.',
            renk: Colors.redAccent,
            ikon: Icons.warning_amber_rounded,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Kurtarma Aşaması ve Zamanlama'),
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
                          ? const Color(0xFF3E2723)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 1
                            ? Colors.orangeAccent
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
                          'Kurtarma Öncesi',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Enkaz Altında Erken Sıvı',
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
                          'Kurtarma Sonrası',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Reperfüzyon / Hiperpotasemi',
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
          if (_secim == 1) _buildKurtarmaOncesiTedavi(),
          if (_secim == 2) _buildKurtarmaSonrasiTedavi(),
          if (_secim == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  '↳ Protokolü görmek için yukarıdaki sol veya sağ kartı seçin',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ),
            ),

          const SizedBox(height: 16),
          _buildHiperpotasemiEkgKutusu(),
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

  Widget _buildKurtarmaOncesiTedavi() {
    final bool isCocuk = _seciliGrup == 'Çocuk';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orangeAccent, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'KURTARMA ÖNCESİ SIVI RESÜSİTASYONU (SB-ASH-Y-35)',
            style: TextStyle(
              color: Colors.orangeAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '• Çocuklarda enkaz altında ulaşılabilen bir ekstremiteden IV/IO hat açın.\n'
                      '• %0.9 NaCl: 15 - 20 mL/kg/saat hızında infüzyon başlatın.\n'
                      '• Sıkışan uzvun basısı kalkmadan önce sıvının verilmiş olması hayat kurtarır.'
                : '1. DAMAR YOLU ERİŞİMİ: Enkaz altındaki uzuvdan ulaşıldığı an IV/IO açın.\n'
                      '2. SIVI PROTOKOLÜ: %0.9 NaCl (SF) 1 LİTRE / SAAT hızında başlatın.\n'
                      '3. Kurtarma işlemi 2 saatten uzun sürerse hızı 0.5 L/saat seviyesine indirin.\n'
                      '4. Bası kalktığında dolaşıma aniden miyoglobin, potasyum ve laktik asit dolacağından sıvı verilmeden enkaz kaldırılmamalıdır!',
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

  Widget _buildKurtarmaSonrasiTedavi() {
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
          const Text(
            'KURTARMA SONRASI & REPERFÜZYON ŞOKU YÖNETİMİ',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '1. Sıvı replasmanını %0.9 NaCl ile sürdürün (idrar çıkışı takibi yapın).\n'
                      '2. EKG\'de sivri T dalgaları veya QRS genişlemesi görülürse:\n'
                      '   • %10 Kalsiyum Glukonat: 0.5 mL/kg IV 5 dakikada yavaş puşe.\n'
                      '   • Sodyum Bikarbonat: 1 mEq/kg IV.\n'
                      '3. Diyaliz imkanı olan Çocuk Nefroloji / Travma merkezine nakledin.'
                : '1. SIVI PROTOKOLÜ (Toplam 3 - 6 L/gün):\n'
                      '   • İdrar çıkışı varsa bol hidrasyona devam edin (hedef idrar > 200-300 mL/saat).\n'
                      '   • İdrar çıkışı yoksa (Anüri/Akut Böbrek Yetmezliği) sıvıyı 0.5 - 1 L/gün seviyesine kısıtlayın.\n\n'
                      '2. HİPERPOTASEMİ ANTİDOT TEDAVİSİ (Aritmi / Sivri T Varlığında):\n'
                      '   • KALSİYUM GLUKONAT (%10): 10 - 20 mL (1-2 ampul) IV 2-5 dakikada yavaş puşe (Miyokardı korur).\n'
                      '   • SODYUM BİKARBONAT (%8.4): 50 mEq (1 ampul) IV infüzyon (Potasyumu hücre içine sokar ve asidozu kırar).\n'
                      '   • SALBUTAMOL: 10 - 20 mg nebülizatör ile sürekli inhalasyon.\n'
                      '   • İNSÜLİN + DEKSTROZ: 10 Ünite Kristalize İnsülin + %20 Dekstroz 150 mL IV.\n\n'
                      '3. Hemodiyaliz ünitesi bulunan kapsamlı merkeze nakledin.',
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

  Widget _buildHiperpotasemiEkgKutusu() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF263238),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.tealAccent, width: 1.5),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.monitor_heart, color: Colors.tealAccent, size: 20),
              SizedBox(width: 8),
              Text(
                'HİPERPOTASEMİ EKG BULGULARI',
                style: TextStyle(
                  color: Colors.tealAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          SizedBox(height: 6),
          Text(
            '• T dalgalarında sivrileşme (Çadır T - R dalgasından yüksek)\n'
            '• P dalgasının düzleşmesi ve PR uzaması\n'
            '• QRS kompleksinde genişleme (> 0.12 sn), dal blokları\n'
            '• Sinüs ritminin kaybolması ve Sinüzoidal dalga (Kardiyak arrest öncesi son aşama!)',
            style: TextStyle(color: Colors.white, fontSize: 12, height: 1.4),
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
}

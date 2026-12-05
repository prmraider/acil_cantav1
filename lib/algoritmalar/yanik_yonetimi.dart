import 'package:flutter/material.dart';

class YanikYonetimiSayfasi extends StatefulWidget {
  const YanikYonetimiSayfasi({super.key});

  @override
  State<YanikYonetimiSayfasi> createState() => _YanikYonetimiSayfasiState();
}

class _YanikYonetimiSayfasiState extends State<YanikYonetimiSayfasi> {
  String _seciliGrup = 'Yetişkin'; // 'Yetişkin', 'Çocuk'
  int _secim = 0; // 1: Termal Yanık / İnhalasyon (Sol), 2: Elektrik ve Kimyasal Yanık (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Yanık Yönetimi ($_seciliGrup)'),
        backgroundColor: const Color(0xFFE65100),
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
            metin: '1. Acil Olgu Yönetimi ve Güvenlik',
            detay:
                '• Yanma sürecini durdurun; takıları ve dar giysileri ödem gelişmeden hemen çıkarın.\n'
                '• Yapışan kıyafetleri veya soyulmuş deriyi ZORLA ÇEKMEYİN, etrafından kesin.\n'
                '• İnhalasyon hasarı belirtilerini (burun kıllarında yanık, isli balgam, stridor, ses kısıklığı) kontrol edin.\n'
                '• Erken entübasyon hazırlığı yapın ve %100 O₂ başlayın.',
            renk: Colors.deepOrangeAccent,
            ikon: Icons.local_fire_department,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Yanık Yüzey Alanı (VYA) ve Derinlik Hesabı',
            detay: _seciliGrup == 'Çocuk'
                ? '• ÇOCUKTA LUND-BROWDER ŞEMASI / AVUÇ İÇİ KURALI:\n'
                      '  -> Çocuğun parmaklar dahil kendi avuç içi = yaklaşık %1 VYA.\n'
                      '  -> Çocuklarda baş %18 (yaşa göre değişir), bacaklar %14\'erdir.\n'
                      '• %10 ve üzeri yanığı olan çocukta musluk suyuyla aşırı soğutma YAPMAYIN (Hipotermi öldürücüdür!).'
                : '• YETİŞKİNDE 9\'LAR KURALI:\n'
                      '  -> Baş-Boyun: %9, Her bir kol: %9, Göğüs-Karın: %18, Sırt-Bel: %18, Her bir bacak: %18, Perine: %1.\n'
                      '  -> Hastanın kendi avuç içi (parmaklar dahil) = %1 VYA.',
            renk: Colors.amberAccent,
            ikon: Icons.calculate_outlined,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '3. Yara Bakımı ve Ağrı Kontrolü',
            detay:
                '• Yanık yüzeyini steril yanık örtüsü (burn sheet) veya temiz kuru pansumanla örtün.\n'
                '• Yoğurt, salça, diş macunu vb. maddeler KESİNLİKLE sürülmez; bülleri PATLATMAYIN.\n'
                '• AĞRI KONTROLÜ (Analjezi):\n'
                '  -> FENTANİL: 1 mcg/kg IV yavaş puşe veya IM / İntranazal.\n'
                '  -> veya MORFİN: 0.1 mg/kg (2-4 mg titre ederek) IV.',
            renk: Colors.indigoAccent,
            ikon: Icons.healing,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Yanığın Tipini ve Mekanizmasını Belirle'),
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
                          ? const Color(0xFFBF360C)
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
                          'Termal Yanık',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Alev / Sıcak Sıvı / İnhalasyon',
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
                          ? const Color(0xFF006064)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 2 ? Colors.cyanAccent : Colors.white30,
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
                          'Elektrik & Kimyasal',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Aritmi / 20 Dk Yıkama',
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
          if (_secim == 1) _buildTermalTedavi(),
          if (_secim == 2) _buildElektrikKimyasalTedavi(),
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
          _buildYanikMerkeziKriterleri(),
          const SizedBox(height: 12),
          _buildOnemliNot(
            'Geniş yanıklarda hastayı soğuturken hipotermiye sokmamaya dikkat edin; termal battaniye ile sıcak tutun.',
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

  Widget _buildTermalTedavi() {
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
          Text(
            '$_seciliGrup: TERMAL YANIK VE SIVI RESÜSİTASYONU',
            style: const TextStyle(
              color: Colors.orangeAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? 'ÇOCUKLARDA SIVI PROTOKOLÜ (PARKLAND / KONSENSÜS):\n'
                      '1. 1 Saatten Kısa Nakiller: 250 - 500 mL Ringer Laktat IV infüzyon.\n'
                      '2. 1 Saatten Uzun Nakiller (Resmi Formül):\n'
                      '   • Toplam 24 Saatlik Sıvı = 3 mL x Vücut Ağırlığı (kg) x Yanık Alanı (%)\n'
                      '   • (Elektrik yanığında 4 mL x kg x % VYA).\n'
                      '   • İlk 8 saatte bu miktarın YARISI (%50\'si) verilir.\n'
                      '   • < 30 kg veya bebeklerde Ringer Laktat ile birlikte hipoglisemiyi önlemek için %5 Dekstroz idamesi eklenmelidir.\n'
                      '3. İdrar çıkışı hedefi: 1 - 1.5 mL/kg/saat.'
                : 'YETİŞKİNLERDE SIVI PROTOKOLÜ:\n'
                      '1. 1 Saatten Kısa Nakiller: 500 - 1000 mL Ringer Laktat IV infüzyon.\n'
                      '2. 1 Saatten Uzun Nakiller (PARKLAND FORMÜLÜ):\n'
                      '   • 24 Saatlik Sıvı = 4 mL x Vücut Ağırlığı (kg) x Yanmış VYA (%)\n'
                      '   • İlk 8 saatte toplam sıvının YARISI verilir (Zaman yanık anından itibaren başlar!).\n'
                      '   • Kalan yarısı sonraki 16 saatte tamamlanır.\n'
                      '3. ŞOK GELİŞİRSE: Hipovolemik Şok Algoritmasına geçin ve bolus Ringer Laktat uygulayın.',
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

  Widget _buildElektrikKimyasalTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.cyanAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ELEKTRİK VE KİMYASAL YANIKLAR',
            style: TextStyle(
              color: Colors.cyanAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. ELEKTRİK YANIKLARI:\n'
            '   • Akım kesilmeden hastaya ASLA dokunmayın (en az 10 metre mesafede bekleyin).\n'
            '   • Yüksek voltaj hastayı fırlatabileceğinden SPİNAL İMMOBİLİZASYON sağlayın.\n'
            '   • Giriş ve çıkış deliklerini arayın (Derin doku hasarı yüzeyden kat kat büyüktür).\n'
            '   • Erken kardiyak monitörizasyon yapın (Malign VF/VT veya asistoli riski).\n'
            '   • Rabdomiyoliz ve akut böbrek yetmezliğini önlemek için agresif Ringer Laktat sıvı tedavisi verin.\n\n'
            '2. KİMYASAL YANIKLAR:\n'
            '   • Kuru toz kimyasalları önce fırçalayarak/süpürerek uzaklaştırın (suyla reaksiyona girebilir).\n'
            '   • Sıvı kimyasallarda etkilenen bölgeyi BOL SU veya %0.9 NaCl ile EN AZ 20 DAKİKA yıkayın.\n'
            '   • Asit-baz nötralizasyonu yapmaya kalkışmayın (Termal ısı açığa çıkar).\n'
            '   • Olası KBRN durumuna karşı hazırlıklı olun ve ambulansı havalandırın.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildYanikMerkeziKriterleri() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF263238),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.orangeAccent, width: 1.5),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.local_hospital, color: Colors.orangeAccent, size: 20),
              SizedBox(width: 8),
              Text(
                'YANIK MERKEZİ / ÜNİTESİ SEVK KRİTERLERİ',
                style: TextStyle(
                  color: Colors.orangeAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          SizedBox(height: 6),
          Text(
            '• Parsiyel kalınlık > %10 VYA (Çocukta > %10, Yetişkinde > %20 VYA)\n'
            '• Yüz, el, ayak, genital bölge, perine ve majör eklemleri içeren yanıklar\n'
            '• Tam kat (3. derece) yanıklar (> %5 VYA)\n'
            '• Elektrik (yıldırım dahil) ve kimyasal yanıklar\n'
            '• İnhalasyon yaralanması eşlik eden yanıklar\n'
            '• Ekstremiteyi çepeçevre (sirküler) saran yanıklar (Kompartman sendromu riski!)',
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

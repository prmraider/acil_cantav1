import 'package:flutter/material.dart';

class AjiteHastaSayfasi extends StatefulWidget {
  const AjiteHastaSayfasi({super.key});

  @override
  State<AjiteHastaSayfasi> createState() => _AjiteHastaSayfasiState();
}

class _AjiteHastaSayfasiState extends State<AjiteHastaSayfasi> {
  String _seciliGrup = 'Yetişkin'; // 'Yetişkin', 'Çocuk'
  int _secim =
      0; // 1: Hafif-Orta Ajitasyon (Sol), 2: Şiddetli / Saldırgan (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Ajite Hastaya Yaklaşım ($_seciliGrup)'),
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
            metin: '1. Olay Yeri ve Ekip Güvenliği (Öncelikli)',
            detay:
                '• Güvenlik sağlanamıyorsa kolluk kuvveti (Polis/Jandarma) desteği isteyin.\n'
                '• Odaya/alana girişte kaçış yolunu kapatmayın, hastayla aranızda güvenli mesafe bırakın.\n'
                '• Kesici, delici alet veya silah varlığını sorgulayın.',
            renk: Colors.redAccent,
            ikon: Icons.security,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Organik Nedenleri Dışla (Tıbbi Değerlendirme)',
            detay:
                '• KAN ŞEKERİ ÖLÇÜMÜ (Hipoglisemiyi mutlaka ekarte edin).\n'
                '• SpO₂ ölçümü (Hipoksi ajitasyonun en sık organik nedenidir).\n'
                '• Kafa travması, intoksikasyon, hipertermi ve postiktal dönemi sorgulayın.',
            renk: Colors.indigoAccent,
            ikon: Icons.bloodtype,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '3. Sözel İletişim ve Yatıştırma (De-eskalasyon)',
            detay:
                '• Sakin, net ve kararlı bir ses tonu kullanın; hastayla tartışmaya girmeyin.\n'
                '• Ortamdaki kalabalığı ve uyaranları azaltın.\n'
                '• Sözel ikna başarılı olursa medikal sedasyondan kaçının.',
            renk: Colors.tealAccent,
            ikon: Icons.record_voice_over,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Ajitasyon ve Saldırganlık Düzeyi'),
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
                          ? const Color(0xFFE65100)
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
                          'Hafif / Orta',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Söz Dinleyen / Anksiyöz',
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
                          'Şiddetli / Saldırgan',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Zarar Verme Riski',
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
          if (_secim == 1) _buildHafifTedavi(),
          if (_secim == 2) _buildSiddetliTedavi(),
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
            'Sedasyon sonrası solunum depresyonuna dikkat! SpO₂ ve solunumu sürekli izleyin; Balon-Valf-Maske ve ileri hava yolu hazır olmalıdır.',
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

  Widget _buildHafifTedavi() {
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
            '$_seciliGrup: HAFİF / ORTA AJİTASYON PROTOKOLÜ',
            style: const TextStyle(
              color: Colors.orangeAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '1. Aileyi veya güven duyduğu bir yakını yanında tutarak sakinleştirin.\n'
                      '2. Ağrısı varsa ağrı kontrolü sağlayın.\n'
                      '3. Sözel yatışma sağlanamazsa düşük doz oral/sublingual sedasyon veya hafif anksiyoliz düşünün (SKKM danışılarak).'
                : '1. Sözel yatıştırma ve çevre düzenlemesi ile güven ortamı sağlayın.\n'
                      '2. Hasta oral alımı kabul ediyorsa oral anksiyolitik (Diazepam 5-10 mg oral) önerilebilir.\n'
                      '3. Tıbbi nedenlere yönelik semptomatik destek verin.',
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

  Widget _buildSiddetliTedavi() {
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
            '$_seciliGrup: ŞİDDETLİ AJİTASYON / MEDİKAL SEDASYON',
            style: const TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? 'ÇOCUKTA ŞİDDETLİ AJİTASYON VE SALDIRGANLIK:\n'
                      '1. Fiziksel kısıtlama gerekiyorsa travmaya yol açmayacak şekilde yumuşak tespit uygulayın.\n'
                      '2. MİDAZOLAM:\n'
                      '   • 0.05 - 0.1 mg/kg IV yavaş puşe veya\n'
                      '   • 0.1 - 0.15 mg/kg IM (Maks: 5 mg).\n'
                      '3. Vital bulguları ve solunumu kesintisiz izleyin.'
                : '1. FİZİKSEL TESPİT:\n'
                      '   • Kendine ve ekibe zarar verme riski varsa en az 4-5 kişiyle güvenli şekilde tespit edin (Yüzüstü yatırmayın, asfiksi riski!).\n\n'
                      '2. BENZODİYAZEPİN (Öncelikli Tercih):\n'
                      '   • MİDAZOLAM: 2.5 - 5 mg IV yavaş veya 5 mg IM (Gerekirse 5-10 dk sonra tekrar).\n'
                      '   • veya DİAZEPAM: 5 - 10 mg IV yavaş puşe (IM emilimi düzensizdir).\n\n'
                      '3. ANTİPSİKOTİK (Psikotik eksitasyon varlığında):\n'
                      '   • HALOPERİDOL: 2.5 - 5 mg IM (EKG\'de QT uzaması ve hipotansiyona dikkat!).\n'
                      '   • Dirençli olguda Midazolam ile kombine edilebilir (SKKM onayı ile).',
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

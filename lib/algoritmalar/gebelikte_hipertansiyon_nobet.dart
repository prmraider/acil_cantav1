import 'package:flutter/material.dart';

class GebelikteHipertansiyonNobetSayfasi extends StatefulWidget {
  const GebelikteHipertansiyonNobetSayfasi({super.key});

  @override
  State<GebelikteHipertansiyonNobetSayfasi> createState() =>
      _GebelikteHipertansiyonNobetSayfasiState();
}

class _GebelikteHipertansiyonNobetSayfasiState
    extends State<GebelikteHipertansiyonNobetSayfasi> {
  int _secim = 0; // 1: Şiddetli Hipertansiyon / Preeklampsi (Sol), 2: Eklampsi / Aktif Nöbet (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Gebelikte HT ve Nöbet (Eklampsi)'),
        backgroundColor: const Color(0xFF4527A0),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: '1. Gebelik Pozisyonu (Sol Lateral)',
            detay:
                '• 20. gebelik haftasından sonra gebeyi SOL YAN (SOL LATERAL) pozisyonda yatırın.\n'
                '• Sırtüstü yatış vena cava inferiora bası yaparak hipotansiyon ve uteroplasental yetmezliğe yol açar.\n'
                '• Geri solumasız maske ile O₂ verin, damar yolunu açın.',
            renk: Colors.deepPurpleAccent,
            ikon: Icons.airline_seat_flat,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Tansiyon ve Semptom Kontrolü',
            detay:
                '• SKB ≥ 160 mmHg veya DKB ≥ 110 mmHg ŞİDDETLİ HİPERTANSİYON\'dur.\n'
                '• Şiddetli baş ağrısı, görme bozukluğu (skotom/bulanık görme), epigastrik ağrı ve hiperrefleksi nöbet habercisidir!',
            renk: Colors.indigoAccent,
            ikon: Icons.speed,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Klinik Durum ve Nöbet Tablosu'),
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
                          ? const Color(0xFF311B92)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 1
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
                          'Preeklampsi',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'KB ≥ 160/110 mmHg',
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
                          'EKLAMPSİ',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Aktif Nöbet / Konvülziyon',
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
          if (_secim == 1) _buildPreeklampsiTedavi(),
          if (_secim == 2) _buildEklampsiTedavi(),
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
            'Gebelikte ve lohusalıkta nöbetin ilk ve temel tedavisi MAGNEZYUM SÜLFAT\'tır! Diazepam ilk tercih değildir.',
          ),
        ],
      ),
    );
  }

  Widget _buildPreeklampsiTedavi() {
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
            'ŞİDDETLİ PREEKLAMPSİ VE ANTİHİPERTANSİF TEDAVİ',
            style: TextStyle(
              color: Colors.purpleAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. TANSİYON HEDEFİ: Hedef Sistolik 140-150 mmHg, Diyastolik 90-100 mmHg\'dir (Aşırı düşürmeyin, plasenta perfüzyonu bozulur!).\n\n'
            '2. ANTİHİPERTANSİF İLAÇLAR:\n'
            '   • LABETALOL: 20 mg IV yavaş puşe (10 dk arayla dozu katlayarak verilebilir).\n'
            '   • Veya HİDRALAZİN: 5 - 10 mg IV yavaş infüzyon.\n'
            '   • Oral tolerans varsa: NİFEDİPİN (Adalat) 10 mg kapsül oral (çiğnetmeden).\n\n'
            '3. NÖBET PROFİLAKSİSİ: Şiddetli baş ağrısı ve görme bulanıklığı varsa nöbeti önlemek için Magnezyum Sülfat yüklemesi planlayın.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildEklampsiTedavi() {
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
            'EKLAMPSİ / 3. TRİMESTER NÖBET PROTOKOLÜ (MAGNEZYUM)',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. HAVA YOLU VE TRAVMA KORUMASI: Başını koruyun, sol lateral pozisyonu koruyun, ağza bir şey sokmayın.\n\n'
            '2. BİRİNCİ BASAMAK İLAÇ (MAGNEZYUM SÜLFAT):\n'
            '   • YÜKLEME DOZU: 4 - 6 g Magnezyum Sülfat (%15\'lik ampullerden 25-30 mL), 100 mL %0.9 NaCl içinde 15 - 20 DAKİKADA IV İNFÜZYON.\n'
            '   • İDAME DOZU: 1 - 2 g/saat IV infüzyon.\n\n'
            '3. DİRENÇLİ NÖBETTE: Nöbet sürerse ek 2 g Magnezyum Sülfat 5 dakikada IV verin veya DİAZEPAM 5 - 10 mg IV puşe ekleyin.\n\n'
            '4. MAGNEZYUM TOKSİSİTESİ VE ANTİDOT:\n'
            '   • Derin tendon refleksleri kaybolur veya solunum sayısı < 12/dk olursa Magnezyumu durdurun.\n'
            '   • ANTİDOT: KALSİYUM GLUKONAT (%10) 10 mL (1 ampul) IV yavaş puşe uygulayın!',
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

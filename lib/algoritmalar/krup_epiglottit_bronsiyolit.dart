import 'package:flutter/material.dart';

class KrupEpiglottitBronsiyolitSayfasi extends StatefulWidget {
  const KrupEpiglottitBronsiyolitSayfasi({super.key});

  @override
  State<KrupEpiglottitBronsiyolitSayfasi> createState() =>
      _KrupEpiglottitBronsiyolitSayfasiState();
}

class _KrupEpiglottitBronsiyolitSayfasiState
    extends State<KrupEpiglottitBronsiyolitSayfasi> {
  int _secim = 0; // 1: Krup, 2: Epiglottit, 3: Bronşiyolit

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Pediatrik Solunum Sıkıntısı'),
        backgroundColor: const Color(0xFFD81B60),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: '1. Çocuğu Sakin Tutun (Anne/Baba Kucağında)',
            detay:
                '• Çocuğu ağlatmaktan ve zorla muayene etmekten kaçının.\n'
                '• Ağlama, üst hava yolu ödemini ve tıkanıklığı dramatik şekilde artırır.\n'
                '• Oksijeni maskeyi yüze bastırmadan, hafif uzaktan ("blow-by") verin.',
            renk: Colors.pinkAccent,
            ikon: Icons.family_restroom,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Klinik Solunum Sesini ve Tabloyu Belirle'),
          const SizedBox(height: 12),

          // 3'lü Seçim Kartı
          Row(
            children: [
              _buildSecimButon(
                kod: 1,
                baslik: 'KRUP',
                alt: 'Havlar Öksürük\nStridor',
                renk: Colors.orangeAccent,
              ),
              const SizedBox(width: 8),
              _buildSecimButon(
                kod: 2,
                baslik: 'EPİGLOTTİT',
                alt: 'Salya / Triffid\nDil Basacağı Yasak!',
                renk: Colors.redAccent,
              ),
              const SizedBox(width: 8),
              _buildSecimButon(
                kod: 3,
                baslik: 'BRONŞİYOLİT',
                alt: '< 2 Yaş Hırıltı\nWheezing',
                renk: Colors.lightBlueAccent,
              ),
            ],
          ),

          const SizedBox(height: 16),
          if (_secim == 1) _buildKrupTedavi(),
          if (_secim == 2) _buildEpiglottitTedavi(),
          if (_secim == 3) _buildBronsiyolitTedavi(),
          if (_secim == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  '↳ Tedavi protokolü için yukarıdan tabloyu seçin',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSecimButon({
    required int kod,
    required String baslik,
    required String alt,
    required Color renk,
  }) {
    final bool secili = _secim == kod;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _secim = kod),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          decoration: BoxDecoration(
            color: secili
                ? renk.withValues(alpha: 0.25)
                : const Color(0xFF263238),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: secili ? renk : Colors.white24,
              width: secili ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Text(
                baslik,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: secili ? renk : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                alt,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: secili ? Colors.white : Colors.white60,
                  fontSize: 10.5,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKrupTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orangeAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'KRUP SENDROMU (LARİNGOTRAKEOBRONŞİT)',
            style: TextStyle(
              color: Colors.orangeAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. KLİNİK: Genellikle 6 ay - 3 yaş arası, gece başlayan havlar tarzda öksürük, seste kabalaşma, inspiratuar stridor.\n\n'
            '2. HAFİF KRUP (İstirahatte stridor yok):\n'
            '   • Nemlendirilmiş soğuk hava/oksijen desteği.\n'
            '   • DEKSAMETAZON: 0.15 - 0.6 mg/kg oral veya IV/IM (Tek doz, Maks: 16 mg).\n\n'
            '3. ORTA - AĞIR KRUP (İstirahatte stridor veya çekilmeler var):\n'
            '   • NEBÜLİZE ADRENALİN: Standart 1:1000\'lik ampulden 0.5 mL/kg (Maksimum 5 mL / 5 mg) nebülizatör ile 10-15 dakikada sulandırmadan verilir.\n'
            '   • Eşzamanlı Deksametazon (0.6 mg/kg IV/IM) veya Metilprednizolon (1-2 mg/kg) uygulayın.\n'
            '   • Adrenalin sonrası rebound ödem gelişebileceğinden çocuk en az 2 saat hastanede izlenmelidir.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildEpiglottitTedavi() {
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
            'AKUT EPİGLOTTİT (HAYATİ TEHLİKE / BAKTERİYEL)',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. KLİNİK TRİAD: Ani başlayan yüksek ateş + Yutma güçlüğü / Ağızdan salya akması (drooling) + Triffid (öne eğik, çene ileri) oturuş pozisyonu.\n\n'
            '2. EN ÖNEMLİ KURAL: AĞIZ İÇİNE KESİNLİKLE DİL BASACAĞI, KAŞIK VB. SOKMAYIN!\n'
            '   • Boğaz muayenesi laringospazm ve tam hava yolu tıkanmasına yol açarak saniyeler içinde arrest geliştirebilir.\n\n'
            '3. YÖNETİM:\n'
            '   • Çocuğu anne kucağında, tercih ettiği pozisyonda tutun.\n'
            '   • Damar yolu açmaya çalışarak ajite ETMEYİN (nakil sırasında sakinse açılabilir).\n'
            '   • Sakinleştirecek şekilde uzaktan O₂ verin.\n'
            '   • Entübasyon ve acil cerrahi hava yolu hazırlığı olan KBB/Çocuk YBÜ merkezine acil nakledin.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildBronsiyolitTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.lightBlueAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'AKUT BRONŞİYOLİT (< 2 YAŞ ALT SOLUNUM YOLU)',
            style: TextStyle(
              color: Colors.lightBlueAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. KLİNİK: Genellikle < 2 yaş (en sık 2-6 ay), 2-3 günlük burun akıntısı ve hafif ateş sonrası gelişen hızlı solunum, hışıltı (wheezing) ve subkostal çekilmeler.\n\n'
            '2. YÖNETİM:\n'
            '   • Üst hava yolu temizliği: Nazal puar veya nazofaringeal aspiratörle burun tıkanıklığını giderin (bebekler burun solunumu yapar).\n'
            '   • Nemlendirilmiş Oksijen ile SpO₂ > %92-94 tutun.\n'
            '   • Rutin steroid veya antibiyotik VERİLMEZ.\n'
            '   • Hışıltı belirginse Salbutamol 0.15 mg/kg nebül ile yanıt testi yapılabilir (yanıt yoksa tekrarlanmaz).\n'
            '   • Dehidratasyon varsa %0.9 NaCl sıvı desteği verin.',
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
}

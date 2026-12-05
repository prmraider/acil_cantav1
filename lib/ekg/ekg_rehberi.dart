import 'package:flutter/material.dart';

import 'dart:math' as math;

import '../algoritmalar/kardiyak_arrest.dart';
import '../algoritmalar/akut_koroner_sendrom.dart';
import '../algoritmalar/tasikardi_yonetimi.dart';
import '../algoritmalar/bradikardi_yonetimi.dart';
import '../algoritmalar/crush_sendromu.dart';

// =====================================================================
// 1. VERİ MODELİ
// =====================================================================
class EkgBilgisi {
  final String baslik;
  final String kategori;
  final String kisaAciklama;
  final List<String> kriterler;
  final String kritikUyari;
  final Color temaRengi;
  final String ritimFormulu;
  final Widget? baglantiliSayfa;
  final String butonMetni;

  EkgBilgisi({
    required this.baslik,
    required this.kategori,
    required this.kisaAciklama,
    required this.kriterler,
    required this.kritikUyari,
    required this.temaRengi,
    required this.ritimFormulu,
    this.baglantiliSayfa,
    this.butonMetni = 'Tedavi Algoritmasına Git',
  });
}

// =====================================================================
// 2. ANA SAYFA (2 SEKMELİ YAPI: REHBER & PRO SİMÜLATÖR)
// =====================================================================
class EkgRehberiSayfasi extends StatelessWidget {
  const EkgRehberiSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 1,
      child: Scaffold(
        backgroundColor: const Color(0xFF121212),
        appBar: AppBar(
          title: const Text(
            'EKG Analiz & Pro Simülatör',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Colors.white,
            ),
          ),
          backgroundColor: const Color(0xFF1E293B),
          elevation: 0,
          bottom: const TabBar(
            indicatorColor: Colors.greenAccent,
            indicatorWeight: 3,
            labelColor: Colors.greenAccent,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.menu_book), text: 'Ritim Rehberi'),
              Tab(icon: Icon(Icons.monitor_heart), text: 'Pro Simülatör'),
            ],
          ),
        ),
        body: const TabBarView(
          physics: NeverScrollableScrollPhysics(),
          children: [_EkgRehberiTab(), _EkgSimulatorTab()],
        ),
      ),
    );
  }
}

// =====================================================================
// 3. BİRİNCİ SEKME: EKG REHBERİ (GRİDEN BEYAZA DÖNEN KARTLAR)
// =====================================================================
class _EkgRehberiTab extends StatefulWidget {
  const _EkgRehberiTab();

  @override
  State<_EkgRehberiTab> createState() => _EkgRehberiTabState();
}

class _EkgRehberiTabState extends State<_EkgRehberiTab> {
  String _seciliKategori = 'Tümü';

  final List<String> _kategoriler = [
    'Tümü',
    'Derivasyon Yerleşimi',
    'STEMI / İskemi',
    'Arrest Ritimleri',
    'Taşikardi',
    'Bradikardi & AV Blok',
    'Dal Blokları & WPW',
    'Elektrolit Bozuklukları',
  ];

  final List<EkgBilgisi> _ekgListesi = [
    EkgBilgisi(
      baslik: 'Standart 12 Derivasyon (V1 - V6)',
      kategori: 'Derivasyon Yerleşimi',
      kisaAciklama: 'Göğüs elektrotlarının standart anatomik yerleşimi.',
      kriterler: [
        'V1: 4. İnterkostal aralık (İKA) sağ sternal kenar.',
        'V2: 4. İKA sol sternal kenar.',
        'V3: V2 ile V4\'ün tam ortası.',
        'V4: 5. İKA midklaviküler hat.',
        'V5: V4 ile aynı yatay hizada, ön aksiller hat.',
        'V6: V4 ile aynı yatay hizada, orta aksiller hat.',
      ],
      kritikUyari: 'Kadın hastalarda V3-V6 elektrotları meme dokusunun üzerine DEĞİL, hemen altına yerleştirilmelidir.',
      temaRengi: const Color(0xFF0284C7),
      ritimFormulu: 'Normal Sinüs Ritmi',
    ),
    EkgBilgisi(
      baslik: 'Sağ Ventrikül Çekimi (V3R - V4R)',
      kategori: 'Derivasyon Yerleşimi',
      kisaAciklama: 'İnferior MI saptandığında Sağ Ventrikül enfarktüsünü dışlamak için çekilir.',
      kriterler: [
        'Standart çekimdeki V3 ve V4 elektrotları sökülür.',
        'V3R: Göğsün sağ tarafında, V1 ile V4R\'nin tam ortasına takılır.',
        'V4R: Göğsün sağ tarafında, 5. İKA sağ midklaviküler hatta takılır.',
      ],
      kritikUyari: 'İnferior MI (II, III, aVF) vakalarında sağ çekim yapılmadan NİTRAT (İsordil) KESİNLİKLE VERİLMEZ!',
      temaRengi: const Color(0xFF0D9488),
      ritimFormulu: 'Normal Sinüs Ritmi',
    ),
    EkgBilgisi(
      baslik: 'Posterior Çekim (V7 - V8 - V9)',
      kategori: 'Derivasyon Yerleşimi',
      kisaAciklama:
          'Kalbin arka duvar iskemisini kanıtlamak için sırttan çekilir.',
      kriterler: [
        'V7: Sol arka aksiller hat (V6 ile aynı hizada).',
        'V8: Sol mid-skapular hat (Skapula ucunun altı).',
        'V9: Sol paraspinal hat (Omurganın sol yanı).',
      ],
      kritikUyari: 'Standart EKG\'de V1-V3\'te ST ÇÖKMESİ varsa mutlaka Posterior çekim yapılıp ST YÜKSELMESİ aranmalıdır.',
      temaRengi: const Color(0xFF16A34A),
      ritimFormulu: 'st_cokus',
    ),
    EkgBilgisi(
      baslik: 'İnferior MI (Alt Duvar)',
      kategori: 'STEMI / İskemi',
      kisaAciklama: 'Kalbin alt duvarının iskemisi (RCA tıkanıklığı).',
      kriterler: [
        'II, III ve aVF derivasyonlarında ST elevasyonu görülür.',
        'I ve aVL derivasyonlarında resiprokal ST çökmesi olabilir.',
      ],
      kritikUyari: 'Sağ ventrikül katılımı riski yüksektir, mutlaka V4R çekin. Nitrat KONTRENDİKEDİR!',
      temaRengi: const Color(0xFFDC2626),
      ritimFormulu: 'stemi',
      baglantiliSayfa: const AkutKoronerSendromSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Anterior MI (Ön Duvar)',
      kategori: 'STEMI / İskemi',
      kisaAciklama: 'Kalbin ön duvar iskemisi (LAD tıkanıklığı).',
      kriterler: [
        'V1, V2, V3 ve V4 derivasyonlarında ST elevasyonu görülür.',
        'II, III, aVF\'de resiprokal çökme görülebilir.',
      ],
      kritikUyari: 'Kardiyojenik şok, akut akciğer ödemi ve ölümcül VF/VT riski çok yüksektir.',
      temaRengi: const Color(0xFFE11D48),
      ritimFormulu: 'stemi',
      baglantiliSayfa: const AkutKoronerSendromSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Lateral MI (Yan Duvar)',
      kategori: 'STEMI / İskemi',
      kisaAciklama: 'Kalbin sol yan duvar iskemisidir (Cx tıkanıklığı).',
      kriterler: ['I, aVL, V5 ve V6 derivasyonlarında ST elevasyonu görülür.'],
      kritikUyari: 'V5 ve V6\'daki ST yükselmelerine dikkat edin.',
      temaRengi: const Color(0xFFEA580C),
      ritimFormulu: 'stemi',
      baglantiliSayfa: const AkutKoronerSendromSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Ventriküler Fibrilasyon (VF)',
      kategori: 'Arrest Ritimleri',
      kisaAciklama:
          'Kalbin kan pompalamak yerine sadece titrediği şoklanabilir ritim.',
      kriterler: [
        'Düzenli bir QRS, P veya T dalgası YOKTUR.',
        'Tamamen düzensiz, kaotik ve dalgalı bir çizgidir.',
      ],
      kritikUyari: 'ŞOKLANABİLİR RİTİM! Derhal DEFİBRİLASYON (ŞOK) gerekir!',
      temaRengi: const Color(0xFFDC2626),
      ritimFormulu: 'Ventriküler Fibrilasyon (VF)',
      baglantiliSayfa: const KardiyakArrestSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Nabızsız Ventriküler Taşikardi (nVT)',
      kategori: 'Arrest Ritimleri',
      kisaAciklama:
          'Geniş QRS\'li, çok hızlı ve nabzın alınamadığı şoklanabilir ritim.',
      kriterler: [
        'Düzenli, geniş ve testere dişi şeklinde hızlı QRS kompleksleri görülür.',
        'Hastanın bilinci kapalı ve karotis nabzı YOKTUR.',
      ],
      kritikUyari: 'Karotis nabzını mutlaka kontrol edin! Nabız varsa Taşikardi algoritmasına göre yönetilir.',
      temaRengi: const Color(0xFFBE123C),
      ritimFormulu: 'Ventriküler Taşikardi (VT)',
      baglantiliSayfa: const KardiyakArrestSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Asistoli (Düz Çizgi)',
      kategori: 'Arrest Ritimleri',
      kisaAciklama: 'Kalpte elektriksel aktivitenin olmadığı arrest ritmidir.',
      kriterler: ['P, QRS veya T dalgası yoktur. Düz bir EKG çizgisi izlenir.'],
      kritikUyari: 'ŞOKLANAMAZ! Derhal KPR ve Adrenalin başlatın.',
      temaRengi: const Color(0xFF475569),
      ritimFormulu: 'Asistoli',
      baglantiliSayfa: const KardiyakArrestSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Süpraventriküler Taşikardi (SVT)',
      kategori: 'Taşikardi',
      kisaAciklama: 'Dar QRS\'li, çok hızlı (150-250/dk) ve düzenli ritim.',
      kriterler: [
        'R-R aralığı tamamen düzenlidir ve QRS dardır (< 0.12 sn).',
        'P dalgaları T dalgasının içine gömüldüğünden seçilemez.',
      ],
      kritikUyari: 'Stabil hastada Vagal Manevra ve ADENOZİN uygulanır. Anstabil hastada Senkronize Kardiyoversiyon yapılır.',
      temaRengi: const Color(0xFF7C3AED),
      ritimFormulu: 'Süpraventriküler Taşikardi (SVT)',
      baglantiliSayfa: const TasikardiYonetimiSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Atriyal Fibrilasyon (AFib)',
      kategori: 'Taşikardi',
      kisaAciklama: 'Dar QRS\'li ve TAMAMEN DÜZENSİZ ritim.',
      kriterler: [
        'R-R aralıkları düzensizdir (İrregüler irregüler).',
        'Belirgin P dalgası YOKTUR; fibrilasyon titremeleri vardır.',
      ],
      kritikUyari: 'Hızlı ventrikül yanıtlı AFib şoka neden olabilir.',
      temaRengi: const Color(0xFF6366F1),
      ritimFormulu: 'Atriyal Fibrilasyon (AFib)',
      baglantiliSayfa: const TasikardiYonetimiSayfasi(),
    ),
    EkgBilgisi(
      baslik: '2. Derece AV Blok Tip 1 (Wenckebach)',
      kategori: 'Bradikardi & AV Blok',
      kisaAciklama:
          'PR mesafesinin giderek uzayıp sonunda bir QRS\'in düşmesi.',
      kriterler: [
        'PR aralığı her vuruda giderek UZAR ve sonunda bir P dalgasına QRS yanıt vermez.',
      ],
      kritikUyari: 'Genellikle iyi huyludur. Semptom yoksa takip edilir.',
      temaRengi: const Color(0xFF0D9488),
      ritimFormulu: '2. Derece Tip 1 (Wenckebach)',
      baglantiliSayfa: const BradikardiYonetimiSayfasi(),
    ),
    EkgBilgisi(
      baslik: '2. Derece AV Blok Tip 2 (Mobitz II)',
      kategori: 'Bradikardi & AV Blok',
      kisaAciklama: 'PR mesafesi sabitken aniden QRS kompleksinin düşmesi.',
      kriterler: [
        'İletilen vurularda PR mesafesi SABİTTİR ancak aniden bir P dalgasını QRS takip etmez.',
      ],
      kritikUyari: 'Tam Bloğa dönüşme riski yüksektir. Transkutan Pacing (TCP) hazırlığı yapılmalıdır.',
      temaRengi: const Color(0xFF0F766E),
      ritimFormulu: '2. Derece Tip 2 (Mobitz II)',
      baglantiliSayfa: const BradikardiYonetimiSayfasi(),
    ),
    EkgBilgisi(
      baslik: '3. Derece AV Blok (Tam Blok)',
      kategori: 'Bradikardi & AV Blok',
      kisaAciklama:
          'Atriyum ve Ventrikül arasındaki tüm elektriksel iletimin kopması.',
      kriterler: [
        'P ve QRS arasında HİÇBİR İLİŞKİ YOKTUR.',
        'Hız genellikle çok düşüktür (20 - 40 /dk).',
      ],
      kritikUyari: 'Atropin VAKİT KAYBETTİRİR. Derhal Adrenalin/Dopamin infüzyonu veya TRANSKUTAN PACING uygulanmalıdır.',
      temaRengi: const Color(0xFF115E59),
      ritimFormulu: '3. Derece (Tam) Blok',
      baglantiliSayfa: const BradikardiYonetimiSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Sol Dal Bloğu (LBBB)',
      kategori: 'Dal Blokları & WPW',
      kisaAciklama:
          'Uyarının sol ventriküle geç ulaşmasıdır (Akut iskemiyi maskeler).',
      kriterler: [
        'QRS kompleksi geniştir (> 0.12 sn).',
        'V1\'de derin S (W şeklinde), V5-V6\'da çentikli R (M şeklinde) görülür.',
      ],
      kritikUyari: 'Göğüs ağrısı olan hastada YENİ GELİŞMİŞ LBBB, STEMI (Akut Kalp Krizi) kabul edilir!',
      temaRengi: const Color(0xFF78350F),
      ritimFormulu: 'Sol Dal Bloğu (LBBB)',
      baglantiliSayfa: const AkutKoronerSendromSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Wolff-Parkinson-White (WPW)',
      kategori: 'Dal Blokları & WPW',
      kisaAciklama:
          'Atriyum ve Ventrikül arasında aksesuar (kestirme) yol bulunması.',
      kriterler: [
        'PR mesafesi kısadır (< 0.12 sn) ve QRS başında eğimli DELTA DALGASI görülür.',
      ],
      kritikUyari:
          'WPW + AFib durumunda AV düğüm baskılayıcı ilaçlar KONTRENDİKEDİR!',
      temaRengi: const Color(0xFF9A3412),
      ritimFormulu: 'wpw',
      baglantiliSayfa: const TasikardiYonetimiSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Hiperpotasemi (K+ Yüksekliği)',
      kategori: 'Elektrolit Bozuklukları',
      kisaAciklama: 'Crush (Ezilme) sendromu veya diyaliz hastalarında görülen ölümcül EKG.',
      kriterler: [
        'Uzun, dar tabanlı ve sivri T dalgaları ("Çadır T").',
        'İleri evrede P kaybolur, QRS genişler.',
      ],
      kritikUyari: 'Miyokardı korumak için DERHAL %10 Kalsiyum Glukonat IV ve Sodyum Bikarbonat uygulanmalıdır!',
      temaRengi: const Color(0xFF0D9488),
      ritimFormulu: 'hiperpotasemi',
      baglantiliSayfa: const CrushSendromuSayfasi(),
    ),
    EkgBilgisi(
      baslik: 'Hipopotasemi (K+ Düşüklüğü)',
      kategori: 'Elektrolit Bozuklukları',
      kisaAciklama: 'Potasyum eksikliğine bağlı repolarizasyon uzaması.',
      kriterler: [
        'T dalgası düzleşir ve T\'den hemen sonra U DALGASI belirginleşir.',
      ],
      kritikUyari: 'Torsades de Pointes gelişme riskini artırır.',
      temaRengi: const Color(0xFF0284C7),
      ritimFormulu: 'hipopotasemi',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtrelenmisListe = _ekgListesi
        .where(
          (item) =>
              _seciliKategori == 'Tümü' || item.kategori == _seciliKategori,
        )
        .toList();
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          color: const Color(0xFF1E293B),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _kategoriler.map((kat) {
                final bool secili = _seciliKategori == kat;
                return Padding(
                  padding: const EdgeInsets.only(right: 6.0),
                  child: ChoiceChip(
                    label: Text(
                      kat,
                      style: TextStyle(
                        color: secili ? Colors.black : Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    selected: secili,
                    selectedColor: Colors.white,
                    backgroundColor: const Color(0xFF334155),
                    onSelected: (_) => setState(() => _seciliKategori = kat),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: filtrelenmisListe.length,
            itemBuilder: (context, index) =>
                _AcilirEkgKarti(ekg: filtrelenmisListe[index]),
          ),
        ),
      ],
    );
  }
}

// =========================================================================
// KAPALIYKEN GRİ (#334155), TIKLANIP AÇILINCA BEYAZ (#FFFFFF) OLAN EKG KARTI
// =========================================================================
class _AcilirEkgKarti extends StatefulWidget {
  final EkgBilgisi ekg;
  const _AcilirEkgKarti({required this.ekg});

  @override
  State<_AcilirEkgKarti> createState() => _AcilirEkgKartiState();
}

class _AcilirEkgKartiState extends State<_AcilirEkgKarti> {
  bool _acikMi = false;

  @override
  Widget build(BuildContext context) {
    final ekg = widget.ekg;

    double ornekHiz = 75;
    double ornekQrs = 0.08;
    double ornekSt = 0.0;
    double ornekT = 0.25;
    bool ornekDuzenli = true;

    if (ekg.ritimFormulu == 'stemi') ornekSt = 0.3;
    if (ekg.ritimFormulu == 'st_cokus') ornekSt = -0.2;
    if (ekg.ritimFormulu == 'hiperpotasemi') ornekT = 0.75;
    if (ekg.ritimFormulu == 'hipopotasemi') ornekT = 0.1;
    if (ekg.ritimFormulu == 'Süpraventriküler Taşikardi (SVT)') {
      ornekHiz = 180;
      ornekQrs = 0.06;
    }
    if (ekg.ritimFormulu == 'Atriyal Fibrilasyon (AFib)') {
      ornekHiz = 115;
      ornekDuzenli = false;
    }
    if (ekg.ritimFormulu == '3. Derece (Tam) Blok') {
      ornekHiz = 38;
      ornekQrs = 0.14;
    }
    if (ekg.ritimFormulu == 'Sol Dal Bloğu (LBBB)') {
      ornekQrs = 0.14;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        // Kapalıyken Gri (#334155), Açılınca Beyaz (#FFFFFF)
        color: _acikMi ? Colors.white : const Color(0xFF334155),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: _acikMi ? ekg.temaRengi : Colors.white24,
          width: _acikMi ? 2.2 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: _acikMi
                ? ekg.temaRengi.withValues(alpha: 0.25)
                : Colors.black38,
            blurRadius: _acikMi ? 12 : 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          onExpansionChanged: (acildi) => setState(() => _acikMi = acildi),
          iconColor: ekg.temaRengi,
          collapsedIconColor: Colors.white70,
          leading: CircleAvatar(
            backgroundColor: _acikMi
                ? ekg.temaRengi.withValues(alpha: 0.15)
                : Colors.white.withValues(alpha: 0.12),
            child: Icon(
              Icons.monitor_heart,
              color: _acikMi ? ekg.temaRengi : Colors.white,
              size: 22,
            ),
          ),
          title: Text(
            ekg.baslik,
            style: TextStyle(
              color: _acikMi ? const Color(0xFF0F172A) : Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 15.5,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3.0),
            child: Text(
              ekg.kategori,
              style: TextStyle(
                color: _acikMi ? ekg.temaRengi : Colors.white70,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            const Divider(color: Color(0xFFCBD5E1), height: 12),

            // Sabit EKG Monitörü
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: double.infinity,
                height: 120,
                color: const Color(0xFF03160C),
                child: EkgCizimAlani(
                  ritimTipi: ekg.ritimFormulu,
                  kalpHizi: ornekHiz,
                  qrsGenisligi: ornekQrs,
                  stSegmenti: ornekSt,
                  tGenligi: ornekT,
                  isDuzenli: ornekDuzenli,
                ),
              ),
            ),
            const SizedBox(height: 12),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                ekg.kisaAciklama,
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: ekg.kriterler
                    .map(
                      (madde) => Padding(
                        padding: const EdgeInsets.only(bottom: 5.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: TextStyle(
                                color: ekg.temaRengi,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                madde,
                                style: const TextStyle(
                                  color: Color(0xFF1E293B),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFDC2626), width: 1.2),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: Color(0xFFDC2626),
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      ekg.kritikUyari,
                      style: const TextStyle(
                        color: Color(0xFF991B1B),
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            if (ekg.baglantiliSayfa != null) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ekg.baglantiliSayfa!,
                    ),
                  ),
                  icon: const Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 16,
                  ),
                  label: Text(
                    ekg.butonMetni,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ekg.temaRengi,
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// =====================================================================
// 4. İKİNCİ SEKME: PRO EKG SİMÜLATÖRÜ
// =====================================================================
class _EkgSimulatorTab extends StatefulWidget {
  const _EkgSimulatorTab();

  @override
  State<_EkgSimulatorTab> createState() => _EkgSimulatorTabState();
}

class _EkgSimulatorTabState extends State<_EkgSimulatorTab> {
  String _seciliRitim = 'Normal Sinüs Ritmi';
  double _kalpHizi = 75;
  double _qrsGenisligi = 0.08;
  double _stSegmenti = 0.0;
  double _tGenligi = 0.25;
  bool _isDuzenli = true;

  final List<String> _ritimTurleri = [
    'Normal Sinüs Ritmi',
    'Sinüs Bradikardisi',
    'Sinüs Taşikardisi',
    'Süpraventriküler Taşikardi (SVT)',
    'Atriyal Fibrilasyon (AFib)',
    'Atriyal Flutter',
    'Ventriküler Taşikardi (VT)',
    'Ventriküler Fibrilasyon (VF)',
    'Asistoli',
    '1. Derece AV Blok',
    '2. Derece Tip 1 (Wenckebach)',
    '2. Derece Tip 2 (Mobitz II)',
    '3. Derece (Tam) Blok',
    'Sol Dal Bloğu (LBBB)',
    'VES / PVC (Erken Vuru)',
  ];

  void _onRitimSecildi(String ritim) {
    setState(() {
      _seciliRitim = ritim;
      _stSegmenti = 0.0;
      _tGenligi = 0.25;
      _isDuzenli = true;

      if (ritim == 'Normal Sinüs Ritmi') {
        _kalpHizi = 75;
        _qrsGenisligi = 0.08;
      } else if (ritim == 'Sinüs Bradikardisi') {
        _kalpHizi = 45;
        _qrsGenisligi = 0.08;
      } else if (ritim == 'Sinüs Taşikardisi') {
        _kalpHizi = 130;
        _qrsGenisligi = 0.08;
      } else if (ritim == 'Süpraventriküler Taşikardi (SVT)') {
        _kalpHizi = 190;
        _qrsGenisligi = 0.06;
        _tGenligi = 0.15;
      } else if (ritim == 'Atriyal Fibrilasyon (AFib)') {
        _kalpHizi = 110;
        _qrsGenisligi = 0.08;
        _isDuzenli = false;
      } else if (ritim == 'Atriyal Flutter') {
        _kalpHizi = 150;
        _qrsGenisligi = 0.08;
      } else if (ritim == 'Ventriküler Taşikardi (VT)') {
        _kalpHizi = 170;
        _qrsGenisligi = 0.16;
      } else if (ritim == '1. Derece AV Blok') {
        _kalpHizi = 65;
        _qrsGenisligi = 0.08;
      } else if (ritim == '2. Derece Tip 1 (Wenckebach)') {
        _kalpHizi = 70;
        _qrsGenisligi = 0.08;
      } else if (ritim == '2. Derece Tip 2 (Mobitz II)') {
        _kalpHizi = 60;
        _qrsGenisligi = 0.08;
      } else if (ritim == '3. Derece (Tam) Blok') {
        _kalpHizi = 35;
        _qrsGenisligi = 0.14;
      } else if (ritim == 'Sol Dal Bloğu (LBBB)') {
        _kalpHizi = 75;
        _qrsGenisligi = 0.14;
      } else if (ritim == 'VES / PVC (Erken Vuru)') {
        _kalpHizi = 75;
        _qrsGenisligi = 0.08;
        _isDuzenli = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isArrest =
        (_seciliRitim == 'Ventriküler Fibrilasyon (VF)' ||
        _seciliRitim == 'Asistoli');

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          color: const Color(0xFF334155),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _seciliRitim,
              dropdownColor: const Color(0xFF334155),
              isExpanded: true,
              icon: const Icon(
                Icons.arrow_drop_down_circle,
                color: Colors.greenAccent,
              ),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
              onChanged: (String? val) {
                if (val != null) _onRitimSecildi(val);
              },
              items: _ritimTurleri.map<DropdownMenuItem<String>>((
                String ritim,
              ) {
                return DropdownMenuItem<String>(
                  value: ritim,
                  child: Text(ritim),
                );
              }).toList(),
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: 170,
          decoration: BoxDecoration(
            color: const Color(0xFF03160C),
            border: Border.symmetric(
              horizontal: BorderSide(
                color: Colors.greenAccent.withValues(alpha: 0.4),
                width: 1.5,
              ),
            ),
          ),
          child: EkgCizimAlani(
            ritimTipi: _seciliRitim,
            kalpHizi: _kalpHizi,
            qrsGenisligi: _qrsGenisligi,
            stSegmenti: _stSegmenti,
            tGenligi: _tGenligi,
            isDuzenli: _isDuzenli,
          ),
        ),
        Container(
          width: double.infinity,
          color: const Color(0xFF1E293B),
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Ritim Düzeni: ',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 10),
              _buildDuzenliToggle(),
            ],
          ),
        ),
        _buildDinamikYorumPaneli(),
        Expanded(
          child: isArrest
              ? const Center(
                  child: Text(
                    'Arrest ritimlerinde dalga parametreleri kilitlidir.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
                  children: [
                    _buildProSlider(
                      baslik: 'Kalp Hızı (BPM)',
                      deger: _kalpHizi,
                      min: 30,
                      max: 250,
                      renk: Colors.greenAccent,
                      birim: ' /dk',
                      ikon: Icons.favorite,
                      onChanged: (val) => setState(() => _kalpHizi = val),
                    ),
                    _buildProSlider(
                      baslik: 'QRS Genişliği',
                      deger: _qrsGenisligi,
                      min: 0.04,
                      max: 0.20,
                      renk: Colors.lightBlueAccent,
                      birim: ' sn',
                      ikon: Icons.linear_scale,
                      onChanged: (val) => setState(() => _qrsGenisligi = val),
                    ),
                    _buildProSlider(
                      baslik: 'ST Segmenti (İskemi / MI)',
                      deger: _stSegmenti,
                      min: -0.3,
                      max: 0.4,
                      renk: Colors.redAccent,
                      birim: ' mV',
                      ikon: Icons.show_chart,
                      onChanged: (val) => setState(() => _stSegmenti = val),
                    ),
                    _buildProSlider(
                      baslik: 'T Dalgası Genliği (Potasyum)',
                      deger: _tGenligi,
                      min: 0.1,
                      max: 0.9,
                      renk: Colors.purpleAccent,
                      birim: ' mV',
                      ikon: Icons.water_drop,
                      onChanged: (val) => setState(() => _tGenligi = val),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildDuzenliToggle() {
    return GestureDetector(
      onTap: () {
        if (_seciliRitim == 'Atriyal Fibrilasyon (AFib)') return;
        setState(() => _isDuzenli = !_isDuzenli);
      },
      child: Container(
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white38),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _isDuzenli ? Colors.greenAccent : Colors.transparent,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                'Düzenli (Regüler)',
                style: TextStyle(
                  color: _isDuzenli ? Colors.black : Colors.white70,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: !_isDuzenli ? Colors.orangeAccent : Colors.transparent,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                'Düzensiz (İrregüler)',
                style: TextStyle(
                  color: !_isDuzenli ? Colors.black : Colors.white70,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDinamikYorumPaneli() {
    String tani = _seciliRitim;
    String tedavi = "Müdahale gerekmez, vital takibi yeterlidir.";
    Color renk = const Color(0xFF15803D);
    Widget? yonlendirme;

    if (_seciliRitim == 'Ventriküler Fibrilasyon (VF)' ||
        _seciliRitim == 'Ventriküler Taşikardi (VT)') {
      tani = "ŞOKLANABİLİR ARREST RİTMİ!";
      tedavi = "Derhal Defibrilasyon yapın ve KPR'ye devam edin.";
      renk = const Color(0xFFDC2626);
      yonlendirme = const KardiyakArrestSayfasi();
    } else if (_seciliRitim == 'Asistoli') {
      tani = "ASİSTOLİ (Şoklanamaz)";
      tedavi = "KPR'ye kesintisiz devam edip erken Adrenalin uygulayın.";
      renk = const Color(0xFF475569);
      yonlendirme = const KardiyakArrestSayfasi();
    } else {
      if (_stSegmenti >= 0.15) {
        tani = "STEMI (Akut Kalp Krizi)";
        tedavi =
            "ACİL! Aspirin, Nitrat (SKB>90 ise) verin. KVC merkezine nakledin.";
        renk = const Color(0xFFDC2626);
        yonlendirme = const AkutKoronerSendromSayfasi();
      } else if (_stSegmenti <= -0.1) {
        tani = "İskemi (ST Çökmesi)";
        tedavi = "Göğüs ağrısı varsa Posterior (V7-V9) EKG çekip ST yüksekliği arayın.";
        renk = const Color(0xFFBE185D);
        yonlendirme = const AkutKoronerSendromSayfasi();
      } else if (_tGenligi >= 0.6) {
        tani = "Hiperpotasemi Şüphesi (Sivri T)";
        tedavi =
            "Crush sendromu veya KBY öyküsü varsa Kalsiyum Glukonat verin.";
        renk = const Color(0xFF7E22CE);
        yonlendirme = const CrushSendromuSayfasi();
      } else if (_kalpHizi < 60) {
        tani = "Bradikardi / AV Blok";
        tedavi = "Semptomatikse (SKB<90, senkop) Atropin veya Pacing düşün.";
        renk = const Color(0xFF0F766E);
        yonlendirme = const BradikardiYonetimiSayfasi();
      } else if (_kalpHizi > 100) {
        tani = "Taşikardi (SVT / AFib vb.)";
        tedavi = "Dar/Geniş ve Düzenli/Düzensiz ayrımı yapıp Adenozin/Kardiyoversiyon planlayın.";
        renk = const Color(0xFFD97706);
        yonlendirme = const TasikardiYonetimiSayfasi();
      }
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: renk, width: 3)),
      ),
      child: Column(
        children: [
          Text(
            tani,
            style: TextStyle(
              color: renk,
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            tedavi,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),
          if (yonlendirme != null) ...[
            const SizedBox(height: 6),
            SizedBox(
              height: 30,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => yonlendirme!),
                ),
                icon: const Icon(
                  Icons.arrow_forward,
                  size: 14,
                  color: Colors.white,
                ),
                label: const Text(
                  'Algoritmaya Git',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(backgroundColor: renk),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProSlider({
    required String baslik,
    required double deger,
    required double min,
    required double max,
    required Color renk,
    required String birim,
    required IconData ikon,
    required ValueChanged<double> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF334155),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(ikon, color: renk, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  baslik,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13.5,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${deger.toStringAsFixed(2)}$birim',
                  style: TextStyle(
                    color: renk,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: renk,
              inactiveTrackColor: Colors.black38,
              trackHeight: 6,
              thumbColor: Colors.white,
              overlayColor: renk.withValues(alpha: 0.2),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 9),
            ),
            child: Slider(
              value: deger,
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
// 5. MATEMATİKSEL EKG ÇİZİCİSİ
// =====================================================================
class EkgCizimAlani extends StatelessWidget {
  final String ritimTipi;
  final double kalpHizi;
  final double qrsGenisligi;
  final double stSegmenti;
  final double tGenligi;
  final bool isDuzenli;

  const EkgCizimAlani({
    super.key,
    required this.ritimTipi,
    required this.kalpHizi,
    required this.qrsGenisligi,
    required this.stSegmenti,
    required this.tGenligi,
    required this.isDuzenli,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: CustomPaint(
        painter: _EkgKagitCizici(
          ritimTipi: ritimTipi,
          kalpHizi: kalpHizi,
          qrsGenisligi: qrsGenisligi,
          stSegmenti: stSegmenti,
          tGenligi: tGenligi,
          isDuzenli: isDuzenli,
        ),
      ),
    );
  }
}

class _EkgKagitCizici extends CustomPainter {
  final String ritimTipi;
  final double kalpHizi;
  final double qrsGenisligi;
  final double stSegmenti;
  final double tGenligi;
  final bool isDuzenli;

  _EkgKagitCizici({
    required this.ritimTipi,
    required this.kalpHizi,
    required this.qrsGenisligi,
    required this.stSegmenti,
    required this.tGenligi,
    required this.isDuzenli,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 10 || size.height <= 10) return;

    double kucukKare = size.width / 75.0;
    if (kucukKare <= 0.5) return;
    double buyukKare = kucukKare * 5.0;

    Paint kilavuzKucuk = Paint()
      ..color = const Color(0xFF00E676).withValues(alpha: 0.12)
      ..strokeWidth = 0.5;
    Paint kilavuzBuyuk = Paint()
      ..color = const Color(0xFF00E676).withValues(alpha: 0.28)
      ..strokeWidth = 1.0;

    for (double i = 0; i <= size.width; i += kucukKare) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i, size.height),
        (i % buyukKare < 1) ? kilavuzBuyuk : kilavuzKucuk,
      );
    }
    for (double i = 0; i <= size.height; i += kucukKare) {
      canvas.drawLine(
        Offset(0, i),
        Offset(size.width, i),
        (i % buyukKare < 1) ? kilavuzBuyuk : kilavuzKucuk,
      );
    }

    Paint ritimBoya = Paint()
      ..color = const Color(0xFF00E676)
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;

    Path ritimYolu = Path();
    double pixelPerMv = kucukKare * 10.0;
    double bazCizgisi = size.height * 0.68;

    for (double x = 0; x < size.width; x += 1.5) {
      double t = x / (size.width / 3.0);
      double y = _matematikselRitimHesapla(t);
      double renderY = bazCizgisi - (y * pixelPerMv);

      if (x == 0) {
        ritimYolu.moveTo(x, renderY);
      } else {
        ritimYolu.lineTo(x, renderY);
      }
    }

    canvas.drawPath(ritimYolu, ritimBoya);
  }

  double _matematikselRitimHesapla(double t) {
    if (ritimTipi == 'Asistoli') return math.sin(t * 40) * 0.015;
    if (ritimTipi == 'Ventriküler Fibrilasyon (VF)') {
      return (math.sin(t * 19) * 0.38) +
          (math.sin(t * 8) * 0.28) +
          (math.cos(t * 31) * 0.15);
    }
    if (ritimTipi == 'Ventriküler Taşikardi (VT)') {
      return math.sin(t * 16) * 0.85;
    }

    double y = 0.0;
    if (ritimTipi == 'Atriyal Fibrilasyon (AFib)') {
      y += math.sin(t * 55) * 0.03 + math.cos(t * 37) * 0.03;
    }
    if (ritimTipi == 'Atriyal Flutter') y += math.sin(t * 22) * 0.15;

    if (ritimTipi == '3. Derece (Tam) Blok') {
      for (int i = 0; i < 6; i++) {
        double pt = i * (60.0 / 80.0);
        if ((t - pt).abs() < 0.05) {
          y += 0.15 * math.sin((t - pt + 0.05) / 0.10 * math.pi);
        }
      }
    }

    double beatAraligi = 60.0 / kalpHizi;
    for (int i = 0; i < 15; i++) {
      double qrsMerkezi = i * beatAraligi + 0.4;

      if (!isDuzenli || ritimTipi == 'Atriyal Fibrilasyon (AFib)') {
        qrsMerkezi += math.sin(i * 13.0) * 0.22;
      }

      double pr = 0.16;
      bool qrsDuser = false;
      bool pCiz = true;
      bool isPVC = false;

      if (ritimTipi == '1. Derece AV Blok') pr = 0.30;
      if (ritimTipi == '2. Derece Tip 1 (Wenckebach)') {
        pr = 0.16 + (i % 4) * 0.06;
        if (i % 4 == 3) qrsDuser = true;
      }
      if (ritimTipi == '2. Derece Tip 2 (Mobitz II)') {
        if (i % 3 == 2) qrsDuser = true;
      }
      if (ritimTipi == '3. Derece (Tam) Blok' ||
          ritimTipi == 'Atriyal Fibrilasyon (AFib)' ||
          ritimTipi == 'Atriyal Flutter') {
        pCiz = false;
      }
      if (ritimTipi == 'VES / PVC (Erken Vuru)' && i == 2) {
        qrsMerkezi -= 0.28;
        isPVC = true;
        pCiz = false;
      }

      if (pCiz && isDuzenli) {
        double pUzaklik = t - (qrsMerkezi - pr);
        if (pUzaklik > -0.05 && pUzaklik < 0.05) {
          y += 0.15 * math.sin((pUzaklik + 0.05) / 0.10 * math.pi);
        }
      }

      if (!qrsDuser) {
        double qrsDt = t - qrsMerkezi;
        double qG = isPVC ? 0.16 : qrsGenisligi;
        double stS = (isPVC || ritimTipi == 'Sol Dal Bloğu (LBBB)')
            ? -0.18
            : stSegmenti;
        double tG = isPVC ? -0.35 : tGenligi;
        double yariQRS = qG / 2.0;

        if (qrsDt > -yariQRS && qrsDt < yariQRS) {
          double norm = (qrsDt + yariQRS) / qG;
          if (isPVC) {
            y += 1.0 * math.sin(norm * math.pi);
          } else if (ritimTipi == 'Sol Dal Bloğu (LBBB)') {
            if (norm < 0.5) {
              y += 0.95 * math.sin(norm / 0.5 * math.pi);
            } else {
              y += 0.75 * math.sin((norm - 0.5) / 0.5 * math.pi);
            }
          } else if (ritimTipi == 'wpw') {
            if (norm < 0.45) {
              y += norm * 2.0;
            } else {
              y += 0.9 * math.sin((norm - 0.45) / 0.55 * math.pi);
            }
          } else {
            if (norm < 0.2) {
              y += -0.15 * math.sin(norm / 0.2 * math.pi);
            } else if (norm < 0.6) {
              y += 1.0 * math.sin((norm - 0.2) / 0.4 * math.pi);
            } else {
              y += -0.25 * math.sin((norm - 0.6) / 0.4 * math.pi);
            }
          }
        }

        double stBasla = yariQRS;
        double stBitis = yariQRS + 0.08;
        double tBitis = stBitis + 0.20;

        if (qrsDt >= stBasla && qrsDt < stBitis) {
          y += stS;
        } else if (qrsDt >= stBitis && qrsDt < tBitis) {
          double tNorm = (qrsDt - stBitis) / 0.20;
          y += stS * (1 - tNorm) + tG * math.sin(tNorm * math.pi);
        } else if (ritimTipi == 'hipopotasemi' &&
            qrsDt >= tBitis &&
            qrsDt < tBitis + 0.12) {
          double uNorm = (qrsDt - tBitis) / 0.12;
          y += 0.14 * math.sin(uNorm * math.pi);
        }
      }
    }
    return y;
  }

  @override
  bool shouldRepaint(covariant _EkgKagitCizici oldDelegate) {
    return ritimTipi != oldDelegate.ritimTipi ||
        kalpHizi != oldDelegate.kalpHizi ||
        qrsGenisligi != oldDelegate.qrsGenisligi ||
        stSegmenti != oldDelegate.stSegmenti ||
        tGenligi != oldDelegate.tGenligi ||
        isDuzenli != oldDelegate.isDuzenli;
  }
}

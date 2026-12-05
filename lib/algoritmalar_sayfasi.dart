import 'package:flutter/material.dart';

import 'algoritmalar/acil_olgu_yonetimi.dart';
import 'algoritmalar/hava_yolu_tikanikligi.dart';
import 'algoritmalar/astim_tedavisi.dart';
import 'algoritmalar/koah_tedavisi.dart';
import 'algoritmalar/akut_koroner_sendrom.dart';
import 'algoritmalar/akut_akciger_odemi.dart';
import 'algoritmalar/kardiyojenik_sok.dart';
import 'algoritmalar/hipovolemik_sok.dart';
import 'algoritmalar/bradikardi_yonetimi.dart';
import 'algoritmalar/tasikardi_yonetimi.dart';
import 'algoritmalar/kardiyak_arrest.dart';
import 'algoritmalar/resusitasyon_sonrasi_bakim.dart';
import 'algoritmalar/ajite_hasta.dart';
import 'algoritmalar/diyabetik_aciller.dart';
import 'algoritmalar/inme_svo.dart';
import 'algoritmalar/nobet_konvulziyon.dart';
import 'algoritmalar/vertigo.dart';
import 'algoritmalar/anafilaksi_alerji.dart';
import 'algoritmalar/hipertermi.dart';
import 'algoritmalar/hipotermi_ve_arrest.dart';
import 'algoritmalar/isirma_ve_sokmalar.dart';
import 'algoritmalar/suda_bogulma.dart';
import 'algoritmalar/yanik_yonetimi.dart';
import 'algoritmalar/zehirlenmeler.dart';
import 'algoritmalar/crush_sendromu.dart';
import 'algoritmalar/kafa_travmasi.dart';
import 'algoritmalar/start_triyaj.dart';
import 'algoritmalar/travmali_hasta_yonetimi.dart';
import 'algoritmalar/acil_dogum_eylemi.dart';
import 'algoritmalar/dogum_komplikasyonlari.dart';
import 'algoritmalar/postpartum_kanama.dart';
import 'algoritmalar/gebelikte_hipertansiyon_nobet.dart';
import 'algoritmalar/normal_yenidogan_bakimi.dart';
import 'algoritmalar/yenidogan_canlandirma.dart';
import 'algoritmalar/krup_epiglottit_bronsiyolit.dart';
import 'algoritmalar/pediatrik_ates_febril_nobet.dart';

class AlgoritmaOgesi {
  final String baslik;
  final String kategori; // 'yetiskin', 'pediatrik', 'yenidogan'
  final String aciklama;
  final Widget sayfa;

  AlgoritmaOgesi({
    required this.baslik,
    required this.kategori,
    required this.aciklama,
    required this.sayfa,
  });
}

class AlgoritmalarSayfasi extends StatefulWidget {
  const AlgoritmalarSayfasi({super.key});

  @override
  State<AlgoritmalarSayfasi> createState() => _AlgoritmalarSayfasiState();
}

class _AlgoritmalarSayfasiState extends State<AlgoritmalarSayfasi> {
  String _aktifKategori = 'yetiskin';
  String _aramaMetni = '';

  final List<AlgoritmaOgesi> _tumAlgoritmalar = [
    // 1. Yetişkin & Ortak Algoritmalar
    AlgoritmaOgesi(
      baslik: 'Acil Olgu Yönetimi',
      kategori: 'yetiskin',
      aciklama: 'Olay yeri güvenliği, XABCDE ve SAMPLE değerlendirmesi',
      sayfa: const AcilOlguYonetimiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Travmalı Hastada Acil Olgu Yönetimi',
      kategori: 'yetiskin',
      aciklama:
          'Altın 10 dakika, X-ABCDE, tansiyon pnömotoraks ve pelvis kemeri',
      sayfa: const TravmaliHastaYonetimiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Kafa Travmalı Hastaya Yaklaşım',
      kategori: 'yetiskin',
      aciklama:
          'GKS ≤ 8, Cushing triadı, KİBAS, baş 30° ve Mannitol ozmoterapisi',
      sayfa: const KafaTravmasiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Crush (Ezilme) Sendromu',
      kategori: 'yetiskin',
      aciklama: 'Enkaz altı SF (1 L/saat), hiperpotasemi profilaksisi ve Kalsiyum/Bikarbonat',
      sayfa: const CrushSendromuSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'START Triyaj Algoritması',
      kategori: 'yetiskin',
      aciklama:
          'Kitlesel olayda 30 sn triyaj (Yeşil, Sarı, Kırmızı, Siyah kodlama)',
      sayfa: const StartTriyajSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Hava Yolu Tıkanıklıkları',
      kategori: 'yetiskin',
      aciklama: 'Kısmi ve Tam tıkanma, Heimlich manevrası ve KPR döngüsü',
      sayfa: const HavaYoluTikanikligiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Astım Atağı Akış Şeması',
      kategori: 'yetiskin',
      aciklama: 'DAKŞ, Sol/Sağ Atak tedavisi, Salbutamol ve İpratropium',
      sayfa: const AstimTedavisiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'KOAH / Amfizem Akış Şeması',
      kategori: 'yetiskin',
      aciklama: 'SpO₂ %88-92 kontrollü O₂, Sol/Sağ Hafif-Orta ve Ciddi Sıkıntı tedavisi',
      sayfa: const KoahTedavisiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Akut Koroner Sendrom (AKS)',
      kategori: 'yetiskin',
      aciklama: '12 D. EKG, Aspirin, Nitrat, Opioid ve Reperfüzyon stratejisi',
      sayfa: const AkutKoronerSendromSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Kalp Yetersizliği / Akut Akciğer Ödemi',
      kategori: 'yetiskin',
      aciklama: 'Oturur pozisyon, CPAP, Nitrat, Furosemid ve Morfin protokolü',
      sayfa: const AkutAkcigerOdemiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Kardiyojenik Şok Yönetimi',
      kategori: 'yetiskin',
      aciklama: 'SKB < 90 mmHg, dikkatli sıvı testi, Noradrenalin ve Dopamin infüzyonu',
      sayfa: const KardiyojenikSokSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Hipovolemik Şok Yönetimi',
      kategori: 'yetiskin',
      aciklama:
          'Hemorajik şok, Permisif hipotansiyon, TXA ve sıvı resüsitasyonu',
      sayfa: const HipovolemikSokSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Bradikardi Yönetimi',
      kategori: 'yetiskin',
      aciklama: 'Stabil vs Anstabil (Atropin, TCP, Adrenalin infüzyonu)',
      sayfa: const BradikardiYonetimiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Nabızlı Taşikardi Yönetimi',
      kategori: 'yetiskin',
      aciklama:
          'Dar/Geniş QRS (Adenozin, Amiodaron) ve Senkronize Kardiyoversiyon',
      sayfa: const TasikardiYonetimiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Kardiyak Arrest Yönetimi',
      kategori: 'yetiskin',
      aciklama:
          'Sol/Sağ Şoklanamaz (Asistoli/NEA) ve Şoklanabilir (VF/nVT) - 4H-4T',
      sayfa: const KardiyakArrestSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Resüsitasyon Sonrası Bakım (ROSC)',
      kategori: 'yetiskin',
      aciklama:
          '6 Klinik durum kartı, Hedef SpO₂/EtCO₂, Tansiyon ve Yönlendirmeler',
      sayfa: const ResusitasyonSonrasiBakimSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'İnme / Serebrovasküler Olay (SVO)',
      kategori: 'yetiskin',
      aciklama: 'FAST kriterleri, kan şekeri, kan basıncı sınırları ve 4.5 saat penceresi',
      sayfa: const InmeSvoSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Nöbet / Konvülziyon',
      kategori: 'yetiskin',
      aciklama: 'Postiktal derlenme vs Status Epilepticus (Diazepam/Midazolam)',
      sayfa: const NobetKonvulziyonSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Diyabetik Aciller',
      kategori: 'yetiskin',
      aciklama: 'KŞ ölçümü, Sol/Sağ Hipoglisemi (Dekstroz/Glukagon) ve Hiperglisemi (SF)',
      sayfa: const DiyabetikAcillerSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Akut Baş Dönmesi / Vertigo',
      kategori: 'yetiskin',
      aciklama:
          'Periferik vs Santral nistagmus ayrımı, antiemetik ve SVO riski',
      sayfa: const VertigoSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Alerjik Reaksiyon ve Anafilaksi',
      kategori: 'yetiskin',
      aciklama: 'Sol/Sağ Lokal Alerji ve Şiddetli Anafilaksi (Adrenalin IM protokolü)',
      sayfa: const AnafilaksiAlerjiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Ajite Hastaya Yaklaşım',
      kategori: 'yetiskin',
      aciklama:
          'Güvenlik, organik nedenler, sözel yatıştırma, Midazolam/Haloperidol',
      sayfa: const AjiteHastaSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Yanık Yönetimi ve Parkland',
      kategori: 'yetiskin',
      aciklama: 'Termal, elektrik, kimyasal yanıklar, Lund-Browder ve Ringer Laktat sıvısı',
      sayfa: const YanikYonetimiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Zehirlenmeler & Antidot Yönetimi',
      kategori: 'yetiskin',
      aciklama:
          'CO, Opioid (Nalokson), CCB, Kolinerjik (Atropin), TCA (Bikarbonat)',
      sayfa: const ZehirlenmelerSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Hipertermi ve Sıcak Çarpması',
      kategori: 'yetiskin',
      aciklama: 'Sıcak bitkinliği vs Sıcak çarpması (Aktif soğutma, soğuk SF)',
      sayfa: const HipertermiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Hipotermi ve Arrest Yönetimi',
      kategori: 'yetiskin',
      aciklama: 'Vücut sıcaklığı < 30°C modifiye KPR (ilaç kısıtlaması) ve gövde ısıtma',
      sayfa: const HipotermiVeArrestSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Zehirli Isırma ve Sokmalar',
      kategori: 'yetiskin',
      aciklama:
          'Yılan, akrep (bası bandajı), trakonya/denizanası (sıcak su/sirke)',
      sayfa: const IsirmaVeSokmalarSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Suda Boğulma Yönetimi',
      kategori: 'yetiskin',
      aciklama:
          'Servikal koruma, 5 kurtarıcı soluk, KPR döngüsü ve hipotermi önleme',
      sayfa: const SudaBogulmaSayfasi(),
    ),

    // 2. Pediatrik Aciller (ÇİLYAD - Çocuklara Özel)
    AlgoritmaOgesi(
      baslik: 'Krup, Epiglottit ve Bronşiyolit',
      kategori: 'pediatrik',
      aciklama: 'Stridor, havlar öksürük (Nebül Adrenalin/Deksametazon) ve epiglottit yasağı',
      sayfa: const KrupEpiglottitBronsiyolitSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Pediatrik Ateş & Febril Havale',
      kategori: 'pediatrik',
      aciklama:
          'PAT değerlendirmesi, Parasetamol/İbuprofen ve Bukkal Midazolam',
      sayfa: const PediatrikAtesFebrilNobetSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Pediatrik Astım Atağı',
      kategori: 'pediatrik',
      aciklama: '0.15 mg/kg Salbutamol nebül, İpratropium ve Metilprednizolon',
      sayfa: const AstimTedavisiSayfasi(baslangicGrubu: 'Çocuk'),
    ),
    AlgoritmaOgesi(
      baslik: 'JumpSTART Çocuk Triyajı',
      kategori: 'pediatrik',
      aciklama: 'Solunumu olmayan çocukta 5 kurtarıcı soluk ve renk kodlaması',
      sayfa: const StartTriyajSayfasi(baslangicGrubu: 'Çocuk'),
    ),
    AlgoritmaOgesi(
      baslik: 'Pediatrik Arrest ve Bradikardi',
      kategori: 'pediatrik',
      aciklama:
          'KH < 60/dk KPR, 15:2 oranı, 4 J/kg şok ve 0.01 mg/kg Adrenalin',
      sayfa: const KardiyakArrestSayfasi(baslangicGrubu: 'Çocuk'),
    ),

    // 3. Doğum & Yenidoğan Algoritmaları
    AlgoritmaOgesi(
      baslik: 'Normal Yenidoğan Bakımı',
      kategori: 'yenidogan',
      aciklama: '3 Altın soru, kurulama, hipotermi önleme, APGAR ve anne tensel temas',
      sayfa: const NormalYenidoganBakimiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Yenidoğan Canlandırması (NRP)',
      kategori: 'yenidogan',
      aciklama:
          'Isıtma, Kurulama, PBV, 3:1 Göğüs Basısı ve Adrenalin Protokolü',
      sayfa: const YenidoganCanlandirmaSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Acil Doğum Eylemi',
      kategori: 'yenidogan',
      aciklama: 'Sahada normal doğum basamakları, baş/omuz doğurtma ve kordon klempleme',
      sayfa: const AcilDogumEylemiSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Doğum Komplikasyonları',
      kategori: 'yenidogan',
      aciklama: 'Kordon sarkması (manuel elevasyon), makat ve ekstremite geliş manevraları',
      sayfa: const DogumKomplikasyonlariSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Postpartum Kanama',
      kategori: 'yenidogan',
      aciklama: 'Uterus atonisi, bimanuel kompresyon, Oksitosin, Karbetosin ve yırtık basısı',
      sayfa: const PostpartumKanamaSayfasi(),
    ),
    AlgoritmaOgesi(
      baslik: 'Gebelikte HT ve Nöbet (Eklampsi)',
      kategori: 'yenidogan',
      aciklama:
          'Sol lateral pozisyon, Labetalol ve Magnezyum Sülfat yükleme/idame',
      sayfa: const GebelikteHipertansiyonNobetSayfasi(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtrelenmisListe = _tumAlgoritmalar.where((item) {
      final kategoriUyumu = item.kategori == _aktifKategori;
      final aranan = _aramaMetni.toLowerCase();
      final aramaUyumu =
          item.baslik.toLowerCase().contains(aranan) ||
          item.aciklama.toLowerCase().contains(aranan);
      return kategoriUyumu && aramaUyumu;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          'Tedavi Algoritmaları',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: const Color(0xFF1B5E20),
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Üst Bölüm: 3'lü Seçim Kartı
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 12, 10, 6),
              child: Row(
                children: [
                  _buildAnaSecimKarti(
                    kategoriKodu: 'yetiskin',
                    baslik: 'Yetişkin',
                    altBaslik: 'Ortak Aciller',
                    ikon: Icons.person,
                    aktifRenk: const Color(0xFF1565C0),
                  ),
                  const SizedBox(width: 6),
                  _buildAnaSecimKarti(
                    kategoriKodu: 'pediatrik',
                    baslik: 'Çocuk',
                    altBaslik: 'ÇİLYAD Acilleri',
                    ikon: Icons.child_care,
                    aktifRenk: const Color(0xFFD81B60),
                  ),
                  const SizedBox(width: 6),
                  _buildAnaSecimKarti(
                    kategoriKodu: 'yenidogan',
                    baslik: 'Yenidoğan',
                    altBaslik: 'Doğum & NRP',
                    ikon: Icons.baby_changing_station,
                    aktifRenk: const Color(0xFF6A1B9A),
                  ),
                ],
              ),
            ),

            const Divider(color: Colors.white24, height: 14),

            // Algoritmalar Listesi
            Expanded(
              child: filtrelenmisListe.isEmpty
                  ? Center(
                      child: Text(
                        _aramaMetni.isEmpty
                            ? 'Bu kategoride henüz algoritma bulunmuyor.'
                            : 'Aradığınız kriterde algoritma bulunamadı.',
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 14,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      itemCount: filtrelenmisListe.length,
                      itemBuilder: (context, index) =>
                          _SecilebilirAlgoritmaKarti(
                            item: filtrelenmisListe[index],
                          ),
                    ),
            ),

            // Alt Kısım: Tek Elle Arama Çubuğu
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFF1E1E1E),
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black54,
                    blurRadius: 10,
                    offset: Offset(0, -3),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
              child: TextField(
                onChanged: (val) => setState(() => _aramaMetni = val),
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText: _aramaIpuclari(),
                  hintStyle: const TextStyle(
                    color: Colors.white54,
                    fontSize: 13,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Colors.greenAccent,
                    size: 22,
                  ),
                  suffixIcon: _aramaMetni.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: Colors.white54,
                            size: 18,
                          ),
                          onPressed: () => setState(() => _aramaMetni = ''),
                        )
                      : null,
                  filled: true,
                  fillColor: const Color(0xFF2C2C2C),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _aramaIpuclari() {
    switch (_aktifKategori) {
      case 'yetiskin':
        return 'Yetişkin algoritmalarında ara...';
      case 'pediatrik':
        return 'Pediatrik algoritmada ara (Krup, Havale)...';
      case 'yenidogan':
      default:
        return 'Doğum ve Yenidoğan algoritmalarında ara...';
    }
  }

  Widget _buildAnaSecimKarti({
    required String kategoriKodu,
    required String baslik,
    required String altBaslik,
    required IconData ikon,
    required Color aktifRenk,
  }) {
    final bool secili = _aktifKategori == kategoriKodu;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _aktifKategori = kategoriKodu;
            _aramaMetni = '';
          });
        },
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          decoration: BoxDecoration(
            color: secili ? aktifRenk : const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: secili ? Colors.white : Colors.white24,
              width: secili ? 2 : 1,
            ),
            boxShadow: secili
                ? [
                    BoxShadow(
                      color: aktifRenk.withValues(alpha: 0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : [],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(ikon, color: Colors.white, size: 24),
              const SizedBox(height: 4),
              Text(
                baslik,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                altBaslik,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: secili ? Colors.white70 : Colors.white54,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// KAPALIYKEN GRİ (#334155), TIKLANIP AÇILINCA BEYAZ (#FFFFFF) OLAN KART WIDGET'I
// =========================================================================
class _SecilebilirAlgoritmaKarti extends StatefulWidget {
  final AlgoritmaOgesi item;
  const _SecilebilirAlgoritmaKarti({required this.item});

  @override
  State<_SecilebilirAlgoritmaKarti> createState() =>
      _SecilebilirAlgoritmaKartiState();
}

class _SecilebilirAlgoritmaKartiState
    extends State<_SecilebilirAlgoritmaKarti> {
  bool _basildiMi = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    Color aktifTemaRengi;
    IconData kategoriIkonu;

    if (item.kategori == 'pediatrik') {
      aktifTemaRengi = const Color(0xFFD81B60);
      kategoriIkonu = Icons.child_care;
    } else if (item.kategori == 'yenidogan') {
      aktifTemaRengi = const Color(0xFF8E24AA);
      kategoriIkonu = Icons.baby_changing_station;
    } else {
      aktifTemaRengi = const Color(0xFF2E7D32);
      kategoriIkonu = Icons.medical_services;
    }

    return GestureDetector(
      onTapDown: (_) => setState(() => _basildiMi = true),
      onTapCancel: () => setState(() => _basildiMi = false),
      onTap: () async {
        setState(() => _basildiMi = true);
        await Future.delayed(const Duration(milliseconds: 140));
        if (!context.mounted) return;
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => item.sayfa),
        );
        if (mounted) setState(() => _basildiMi = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          // Kapalıyken Gri (#334155), Tıklanınca/Basıldığında Beyaz (#FFFFFF)
          color: _basildiMi ? Colors.white : const Color(0xFF334155),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _basildiMi
                ? aktifTemaRengi
                : aktifTemaRengi.withValues(alpha: 0.7),
            width: _basildiMi ? 2.2 : 1.4,
          ),
          boxShadow: [
            BoxShadow(
              color: _basildiMi
                  ? aktifTemaRengi.withValues(alpha: 0.3)
                  : Colors.black38,
              blurRadius: _basildiMi ? 10 : 4,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 6,
          ),
          leading: Icon(
            kategoriIkonu,
            color: _basildiMi ? aktifTemaRengi : Colors.white,
            size: 26,
          ),
          title: Text(
            item.baslik,
            style: TextStyle(
              // Kapalıyken beyaz yazı, açılınca koyu lacivert/siyah net yazı
              color: _basildiMi ? const Color(0xFF0F172A) : Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              item.aciklama,
              style: TextStyle(
                color: _basildiMi ? const Color(0xFF475569) : Colors.white70,
                fontSize: 12.5,
              ),
            ),
          ),
          trailing: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: _basildiMi ? aktifTemaRengi : Colors.white54,
          ),
        ),
      ),
    );
  }
}

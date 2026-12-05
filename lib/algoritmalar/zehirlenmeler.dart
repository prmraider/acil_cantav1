import 'package:flutter/material.dart';

class ZehirlenmelerSayfasi extends StatefulWidget {
  const ZehirlenmelerSayfasi({super.key});

  @override
  State<ZehirlenmelerSayfasi> createState() => _ZehirlenmelerSayfasiState();
}

class _ZehirlenmelerSayfasiState extends State<ZehirlenmelerSayfasi> {
  String _seciliGrup = 'Yetişkin'; // 'Yetişkin', 'Çocuk'
  int _seciliToksin = 0; // 0: Karbonmonoksit, 1: Opioid, 2: Kalsiyum Kanal Blokörü, 3: Kolinerjik/Tarım İlacı, 4: Trisiklik Antidepresan (TCA), 5: Yüksek Doz İlaç/Genel

  final List<String> _toksinListesi = [
    'Karbonmonoksit (CO)',
    'Narkotik / Opioid',
    'Kalsiyum Kanal Blokörü',
    'Kolinerjik / Organofosfat',
    'Trisiklik Antidepresan',
    'Yüksek Doz İlaç / Genel',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Zehirlenmeler & Antidot ($_seciliGrup)'),
        backgroundColor: const Color(0xFF5D4037),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildGrupSecici(),
          const SizedBox(height: 12),
          _buildNakilBanner(),
          const SizedBox(height: 12),

          // Ortak 1. Adım
          _buildAkisKutusu(
            baslik: '1. Olay Yeri Güvenliği, KKE ve UZEM 114',
            detay:
                '• Kişisel koruyucu ekipman (KKE) eksiksiz olmalıdır (cilt/hava yolu temasına dikkat!).\n'
                '• İlaç kutuları, enjektör, blister veya kimyasal madde kaplarını hastaneye teslim etmek üzere muhafaza edin.\n'
                '• SKKM / UZEM (Ulusal Zehir Danışma Merkezi - 114) ile iletişim kurun.',
            renk: Colors.brown.shade300,
            ikon: Icons.security,
          ),
          _buildAsagiOk(),

          // Ortak 2. Adım
          _buildAkisKutusu(
            baslik: '2. ABCDE, Vital ve Kan Şekeri Kontrolü',
            detay:
                '• Solunum depresyonunda BVM ile destekleyin (SpO₂ hedefi > %94).\n'
                '• KAN ŞEKERİ: Hipoglisemiyi dışlayın (< 60 mg/dL ise derhal Dekstroz verin).\n'
                '• KUSTURMAYIN! Kostik/asit, hidrokarbon ve bilinç kapalı hastada kusturmak kesinlikle kontrendikedir.',
            renk: Colors.indigoAccent,
            ikon: Icons.bloodtype,
          ),
          _buildAsagiOk(),

          // Karar Başlığı
          _buildKararKutusu('ZEHİRLENME ETKENİNİ / TOKSİDROMLARI SEÇİN'),
          const SizedBox(height: 12),

          // Yatay Toksin Seçim Çipleri
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(_toksinListesi.length, (index) {
                final bool secili = _seciliToksin == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(
                      _toksinListesi[index],
                      style: TextStyle(
                        color: secili ? Colors.black : Colors.white70,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    selected: secili,
                    selectedColor: Colors.amberAccent,
                    backgroundColor: const Color(0xFF263238),
                    onSelected: (_) => setState(() => _seciliToksin = index),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 16),

          // Seçilen Toksinin Detay Tedavi Kartı
          _buildToksinTedaviAlani(),

          const SizedBox(height: 16),
          _buildOnemliNot(
            'Tüm zehirlenmeler adli vakadır. Hastanın bilinç durumu hızla değişebileceğinden damar yolunu (DAKŞ) ve kardiyak monitörizasyonu sürekli açık tutun.',
          ),
        ],
      ),
    );
  }

  Widget _buildToksinTedaviAlani() {
    switch (_seciliToksin) {
      case 0:
        return _buildKarbonmonoksitTedavi();
      case 1:
        return _buildOpioidTedavi();
      case 2:
        return _buildKalsiyumKanalTedavi();
      case 3:
        return _buildKolinerjikTedavi();
      case 4:
        return _buildTcaTedavi();
      case 5:
      default:
        return _buildGenelYuksekDozTedavi();
    }
  }

  // 1. Karbonmonoksit (CO)
  Widget _buildKarbonmonoksitTedavi() {
    return _buildKartGovdesi(
      baslik: '$_seciliGrup: KARBONMONOKSİT (CO) ZEHİRLENMESİ',
      renk: Colors.redAccent,
      icerik:
          '1. BULGULAR: Baş ağrısı, baş dönmesi, bulantı/kusma, konfüzyon, senkop, göğüs ağrısı, kiraz kırmızısı cilt (nadir/geç bulgu).\n'
          '   • Standart Pulse Oksimetre hatalı olarak yüksek SpO₂ gösterir (Karboksihemoglobini ayırt edemez)!\n\n'
          '2. TEDAVİ PROTOKOLÜ:\n'
          '   • Hastayı derhal ortamdan çıkarıp temiz havaya alın.\n'
          '   • %100 OKSİJEN: Geri solumasız rezervuarlı maske ile 12 - 15 L/dk O₂ uygulayın (CO yarı ömrünü 320 dakikadan 80 dakikaya indirir).\n'
          '   • Gebelerde, bilinci kapalı olanlarda, EKG\'de iskemi/aritmi varlığında ve nöbet geçirenlerde Hiperbarik Oksijen (HBOT) merkezine nakil planlayın.',
    );
  }

  // 2. Narkotik / Opioid
  Widget _buildOpioidTedavi() {
    final bool isCocuk = _seciliGrup == 'Çocuk';
    return _buildKartGovdesi(
      baslik: '$_seciliGrup: NARKOTİK / OPİOİD (DOZ AŞIMI)',
      renk: Colors.orangeAccent,
      icerik: isCocuk
          ? '1. KLİNİK TRİAD: Solunum depresyonu + Nokta (pinpoint) pupiller + Bilinç kaybı.\n\n'
                '2. NALOKSON PROTOKOLÜ:\n'
                '   • 0.1 mg/kg IV / IO / IM / SC (veya İntranazal).\n'
                '   • Tek doz maksimum: 2 mg (Toplam maks: 10 mg).\n'
                '   • Yanıt yoksa 2 - 3 dakikada bir tekrarlayın.\n'
                '   • Hedef: Hastayı tamamen uyandırmak değil, yeterli spontan solunumu sağlamaktır.'
          : '1. KLİNİK: Solunum sayısı < 10/dk veya apne, iğne ucu miyozis, siyanoz, bradikardi, hipotansiyon.\n\n'
                '2. NALOKSON UYGULAMASI (SB-ASH-Y-32):\n'
                '   • Solunum depresyonu varsa: NALOKSON 0.4 - 2 mg IV / IM / IO / SC.\n'
                '   • IV yol yoksa 0.8 mg IM iki kez uygulanabilir.\n'
                '   • Apne / Siyanozda başlangıç dozu 2 mg IV verilebilir.\n'
                '   • Düzelme olmazsa her 2 - 3 dakikada bir tekrarlayın (Maksimum 10 mg).\n'
                '   • Solunum çabası geri geldiğinde veya ajitasyon başladığında IV enjeksiyonu sonlandırın.\n'
                '   • Hipotansiyonda %0.9 NaCl (SF) yüklemesi yapın.',
    );
  }

  // 3. Kalsiyum Kanal Blokörleri (CCB)
  Widget _buildKalsiyumKanalTedavi() {
    return _buildKartGovdesi(
      baslik: '$_seciliGrup: KALSİYUM KANAL BLOKÖRÜ (CCB) ZEHİRLENMESİ',
      renk: Colors.purpleAccent,
      icerik:
          '1. BULGULAR: Ciddi bradikardi, hipotansiyon (SKB < 90 mmHg), iletim gecikmeleri (AV bloklar), şok, hiperglisemi (beta hücre inhibisyonu nedeniyle).\n\n'
          '2. TEDAVİ BASAMAKLARI (SB-ASH-Y-49):\n'
          '   • 10 - 15 L/dk O₂ verin, kardiyak monitörizasyonu sağlayın.\n'
          '   • BRADİkARDİ VE BLOK İÇİN: ATROPİN 1 mg IV puşe uygulayın (Çocukta: 0.02 mg/kg).\n'
          '   • HİPOTANSİYON İÇİN: %0.9 NaCl bolus sıvı desteği verin.\n'
          '   • ANTİDOT (Kalsiyum Desteği - SKKM Onayıyla):\n'
          '     -> %10 Kalsiyum Glukonat: Yetişkinde 10 - 20 mL IV (1-2 ampul) 5-10 dakikada yavaş puşe.\n'
          '     -> Çocukta: %10 Kalsiyum Glukonat 0.5 mL/kg (Maks: 10 mL) yavaş IV.\n'
          '   • Dirençli olguda Transkutan Pacing (TCP) ve Glukagon düşünün.',
    );
  }

  // 4. Kolinerjik / Organofosfat / Tarım İlaçları
  Widget _buildKolinerjikTedavi() {
    final bool isCocuk = _seciliGrup == 'Çocuk';
    return _buildKartGovdesi(
      baslik:
          '$_seciliGrup: KOLİNERJİK AJANLAR / ORGANOFOSFATLAR (SB-ASH-Y-31)',
      renk: Colors.tealAccent,
      icerik: isCocuk
          ? '1. KLİNİK: DUMBELS (Aşırı terleme, tükürük, idrar kaçırma, bronkore/raller, miyozis, bradikardi).\n\n'
                '2. ATROPİN SÜLFAT:\n'
                '   • 0.05 mg/kg IV (Min: 0.1 mg) uygulayın.\n'
                '   • Akciğerler kuruyana kadar 5 dakikada bir dozu ikiye katlayarak tekrarlayın.'
          : '1. ÖNCELİK: KKE kullanın! Cilt emilimini önleyin, kıyafetleri çıkarıp cildi yıkayın.\n\n'
                '2. ATROPİNİZASYON PROTOKOLÜ:\n'
                '   • Ciddi semptomlar (solunum distresi, yoğun bronkore, bradikardi < 60/dk):\n'
                '   • ATROPİN 1 - 3 mg IV puşe verin (IV açılamazsa 2 - 6 mg IM).\n'
                '   • Trakeobronşiyal sekresyonlar kuruyuncaya kadar her 5 dakikada bir tekrarlayın.\n'
                '   • Atropinizasyon kriteri pupiller değil; trakeal sekresyonun kesilmesi ve akciğer seslerinin açılmasıdır!\n'
                '   • Kas fasikülasyonları ve nöbette Diazepam 5 - 10 mg IV uygulayın.',
    );
  }

  // 5. Trisiklik Antidepresan (TCA)
  Widget _buildTcaTedavi() {
    return _buildKartGovdesi(
      baslik:
          '$_seciliGrup: TRİSİKİK ANTİDEPRESAN (TCA) ZEHİRLENMESİ (SB-ASH-Y-33)',
      renk: Colors.pinkAccent,
      icerik:
          '1. BULGULAR: Bilinç bulanıklığı, midriyazis, kuru cilt, taşikardi (> 120/dk), nöbet, hipotansiyon ve KARDİYOTOKSİSİTE.\n'
          '   • EKG BULGUSU: QRS genişlemesi (QRS > 0.10 - 0.12 sn), aVR derivasyonunda terminal R dalgası yüksekliği.\n\n'
          '2. SODYUM BİKARBONAT (%8.4 NaHCO3 - Temel Antidot):\n'
          '   • Endikasyon: QRS > 0.12 sn, ventriküler disritmiler veya sıvıya dirençli hipotansiyon.\n'
          '   • DOZ: 1 - 2 mEq/kg (50 mEq / 50 mL ampul) IV 2 dakikada yavaş puşe.\n'
          '   • QRS daralmazsa 15 dakika sonra tekrarlayın (Hedef kan pH: 7.45 - 7.55).\n\n'
          '3. EK YÖNETİM:\n'
          '   • Nöbet gelişirse Diazepam 5-10 mg IV uygulayın.\n'
          '   • Ventriküler taşikardi sürerse 2 g Magnezyum Sülfat IV infüzyon düşünün.\n'
          '   • Sodyum kanal blokajı yapan antiaritmikler (Lidokain hariç) KONTRENDİKEDİR!',
    );
  }

  // 6. Yüksek Doz İlaç Alımı / Genel
  Widget _buildGenelYuksekDozTedavi() {
    final bool isCocuk = _seciliGrup == 'Çocuk';
    return _buildKartGovdesi(
      baslik: '$_seciliGrup: YÜKSEK DOZ İLAÇ ALIMI VE GENEL DEKONTAMİNASYON',
      renk: Colors.lightBlueAccent,
      icerik:
          '1. İLK BASAMAK: ABCDE stabilizasyonu, vital bulgular ve kardiyak monitörizasyon.\n\n'
          '2. AKTİF KÖMÜR PROTOKOLÜ:\n'
          '   • Şart: Bilinç açık, hava yolu refleksleri tam ve oral alımdan sonraki ilk 1 saat içinde.\n'
          '   • Doz: ${isCocuk ? "1 g/kg (suyla süspansiyon yapılarak)" : "50 g oral yolla"}.\n'
          '   • ETKİSİZ OLDUĞU DURUMLAR: Demir, lityum, potasyum, kurşun, etanol, asit ve alkaliler.\n\n'
          '3. HİPOTANSİYONDA: Kristaloid sıvı (%0.9 NaCl) infüzyonu yapın, yanıt yoksa SKKM ile vazopressör planlayın.\n'
          '4. NÖBET VARSA: Nöbet / Konvülziyon Algoritmasını uygulayın (Diazepam/Midazolam).',
    );
  }

  Widget _buildKartGovdesi({
    required String baslik,
    required Color renk,
    required String icerik,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: renk, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.medication, color: renk, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  baslik,
                  style: TextStyle(
                    color: renk,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.5,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 18),
          Text(
            icerik,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              height: 1.45,
            ),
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
              onTap: () => setState(() => _seciliGrup = 'Yetişkin'),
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
              onTap: () => setState(() => _seciliGrup = 'Çocuk'),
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

  Widget _buildAkisKutusu({
    required String baslik,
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
            Icon(ikon, color: renk, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                baslik,
                style: TextStyle(
                  color: renk,
                  fontSize: 14.5,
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

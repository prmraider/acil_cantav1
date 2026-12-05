import 'package:flutter/material.dart';

import 'kafa_travmasi.dart';
import 'hipovolemik_sok.dart';

class TravmaliHastaYonetimiSayfasi extends StatefulWidget {
  const TravmaliHastaYonetimiSayfasi({super.key});

  @override
  State<TravmaliHastaYonetimiSayfasi> createState() =>
      _TravmaliHastaYonetimiSayfasiState();
}

class _TravmaliHastaYonetimiSayfasiState
    extends State<TravmaliHastaYonetimiSayfasi> {
  String _seciliGrup = 'Yetişkin';
  int _secilenYaralanma =
      0; // 1: Toraks Travması (Sol), 2: Pelvis ve Ekstremite (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Travmalı Hasta Yönetimi ($_seciliGrup)'),
        backgroundColor: const Color(0xFFC62828),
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
            metin: '1. Olay Yeri & "Altın 10 Dakika" Kuralı',
            detay:
                '• Ekip güvenliği, mekanizma değerlendirmesi ve adli kanıtların korunması.\n'
                '• Kritik travma hastasında olay yerinde kalış süresi 10 DAKİKAYI GEÇMEMELİDİR!',
            renk: Colors.redAccent,
            ikon: Icons.timer,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Birincil Bakı: X-ABCDE Yaklaşımı',
            detay:
                '• X (eXsanguinating): Masif dış kanamaya Turnike / Doğrudan bası.\n'
                '• A (Airway): Çene itme (Jaw-thrust) ile hava yolunu aç, servikal boyunluk tak.\n'
                '• B (Breathing): SpO₂ ≥ %94 tut, göğüs hareketlerini ve trakeayı incele.\n'
                '• C (Circulation): Nabız (< 120), KGD (< 2 sn), SKB (> 90 mmHg). Geniş iki damar yolu aç.\n'
                '• D (Disability): GKS ve pupil kontrolü yap.\n'
                '• E (Exposure): Giysileri keserek tüm vücudu kontrol et, hipotermiden koru.',
            renk: Colors.indigoAccent,
            ikon: Icons.medical_services,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Hayati Tehdit Eden Kritik Travma Bölgesi'),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secilenYaralanma = 1),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _secilenYaralanma == 1
                          ? const Color(0xFFB71C1C)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secilenYaralanma == 1
                            ? Colors.redAccent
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
                          'Toraks Travması',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Tansiyon Pnömotoraks',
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
                  onTap: () => setState(() => _secilenYaralanma = 2),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _secilenYaralanma == 2
                          ? const Color(0xFF0D47A1)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secilenYaralanma == 2
                            ? Colors.lightBlueAccent
                            : Colors.white30,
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
                          'Pelvis & Ekstremite',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Kemer / Açık Kırık',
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
          if (_secilenYaralanma == 1) _buildToraksTedavi(),
          if (_secilenYaralanma == 2) _buildPelvisEkstremiteTedavi(),
          if (_secilenYaralanma == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  '↳ Tedavi protokolünü görmek için yukarıdaki sol veya sağ kartı seçin',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ),
            ),

          const SizedBox(height: 14),

          // İlgili Algoritmalara Hızlı Geçiş Butonları
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const KafaTravmasiSayfasi(),
                    ),
                  ),
                  icon: const Icon(
                    Icons.psychology,
                    size: 16,
                    color: Colors.purpleAccent,
                  ),
                  label: const Text(
                    'Kafa Travması',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.purpleAccent),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HipovolemikSokSayfasi(),
                    ),
                  ),
                  icon: const Icon(
                    Icons.water_drop,
                    size: 16,
                    color: Colors.redAccent,
                  ),
                  label: const Text(
                    'Kanamalı Şok',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.redAccent),
                  ),
                ),
              ),
            ],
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
                _secilenYaralanma = 0;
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
                _secilenYaralanma = 0;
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

  Widget _buildToraksTedavi() {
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
            'HAYATI TEHDİT EDEN GÖĞÜS TRAVMALARI (SB-ASH-Y-34)',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. TANSİYON PNÖMOTORAKS:\n'
            '   • Bulgular: Ani dispne, tek taraflı solunum sesi kaybı, trakeal deviasyon, boyun ven dolgunluğu ve hipotansiyon.\n'
            '   • MÜDAHALE: Acil İĞNE DEKOMPRESYONU uygulayın (2. İnterkostal aralık - Midklavikuler hat veya 4-5. İnterkostal aralık - Ön aksiller hat, kotun üst kenarından).\n\n'
            '2. AÇIK PNÖMOTORAKS ("Emici Göğüs Yarası"):\n'
            '   • Üç tarafı kapalı, tek tarafı açık valv tipi pansuman (Ventil pansuman) uygulayın.\n\n'
            '3. YELKEN GÖĞÜS (Flail Chest):\n'
            '   • Paradoksal solunum bölgesine hafif rulo sargı desteği verin; gerekirse PBV uygulayın.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildPelvisEkstremiteTedavi() {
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
            'PELVİS VE MAJÖR EKSTREMİTE YARALANMALARI',
            style: TextStyle(
              color: Colors.lightBlueAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. PELVİS KIRIKLARI:\n'
            '   • Pelvis instabilitesi büyük retroperitoneal masif kanamalara neden olur.\n'
            '   • Pelvise asla tekrar tekrar basarak muayene ETMEYİN!\n'
            '   • Pelvis sabitleyici kemer (pelvic binder) veya çarşaf ile trokanter majör hizasından sabitleyin.\n\n'
            '2. EKSTREMİTE VE AÇIK KIRIKLAR:\n'
            '   • Turnike: Arteriyel fışkırır kanamada derhal eklemin 5-7 cm yukarısına uygulayın.\n'
            '   • Açık kırıkları steril örtüyle kapatıp atelleyin.\n'
            '   • Nabız, motor ve duyu (NMD) muayenesini sabitleme öncesi ve sonrası kaydedin.',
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
}

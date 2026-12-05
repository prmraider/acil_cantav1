import 'package:flutter/material.dart';

import 'bradikardi_yonetimi.dart';
import 'tasikardi_yonetimi.dart';
import 'kardiyak_arrest.dart';

class ResusitasyonSonrasiBakimSayfasi extends StatefulWidget {
  const ResusitasyonSonrasiBakimSayfasi({super.key});

  @override
  State<ResusitasyonSonrasiBakimSayfasi> createState() =>
      _ResusitasyonSonrasiBakimSayfasiState();
}

class _ResusitasyonSonrasiBakimSayfasiState
    extends State<ResusitasyonSonrasiBakimSayfasi> {
  String _seciliGrup = 'Yetişkin'; // 'Yetişkin', 'Çocuk'

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Resüsitasyon Sonrası Bakım ($_seciliGrup)'),
        backgroundColor: const Color(0xFF1565C0),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildGrupSecici(),
          const SizedBox(height: 12),
          _buildNakilBanner(),
          const SizedBox(height: 12),

          // Basamak 1: ROSC
          _buildAkisKutusu(
            baslik: '1. SPONTAN DOLAŞIM SAĞLANDI (ROSC)',
            detay: '• Nabız geri döndü.\n• 2 dakikada bir ritim ve nabız kontrolü yapın.\n• Yeniden arrest gelişirse derhal Arrest Algoritmasına geçin.',
            renk: Colors.greenAccent,
            ikon: Icons.favorite,
          ),
          _buildAsagiOk(),

          // Basamak 2: Havayolu ve Oksijenasyon
          _buildAkisKutusu(
            baslik: '2. HAVAYOLU VE SOLUNUM DEĞERLENDİRMESİ',
            detay: '• Spontan solunum yoksa oksijenizasyon ve ventilasyonu sürdürün.\n• Hedef SpO₂: %94 - %98 (aşırı hiperoksiden kaçının).\n• Normokapni sağlayın (EtCO₂: 35 - 40 mmHg, 10-12 soluk/dk).',
            renk: Colors.blueAccent,
            ikon: Icons.air,
          ),
          _buildAsagiOk(),

          // Basamak 3: EKG ve Vital
          _buildAkisKutusu(
            baslik: '3. 12 DERİVASYONLU EKG VE VİTAL İZLEM',
            detay: '• Hemen 12 derivasyonlu EKG çekin.\n• STEMI varlığında primer PKG (Anjiyo) merkezine doğrudan nakil bildirin.\n• Vital bulguları sürekli monitörize edin.',
            renk: Colors.amberAccent,
            ikon: Icons.monitor_heart,
          ),
          _buildAsagiOk(),

          // Karar / Klinik Sorunlar Başlığı
          _buildKararKutusu('KLİNİK BULGUYA GÖRE YÖNETİM'),
          const SizedBox(height: 14),

          // 6 ADET KLİNİK KART VE ALGORİTMA BUTONLARI
          // Kart 1: Hipotansiyon
          _buildKlinikKarti(
            baslik: 'HİPOTANSİYON (Sistolik KB < 90 mmHg)',
            icerik:
                '• Bolus sıvı desteği: %0.9 NaCl 20 mL/kg IV infüzyon.\n'
                '• Hipotansiyon devam ediyorsa Vazopressör infüzyonu başla:\n'
                '  -> Adrenalin: 0.1 - 0.5 mcg/kg/dk veya\n'
                '  -> Dopamin: 5 - 10 mcg/kg/dk (veya Noradrenalin).',
            renk: Colors.redAccent,
            ikon: Icons.speed,
            butonMetni: null,
            onButonTap: null,
          ),
          const SizedBox(height: 10),

          // Kart 2: Ventriküler Aritmiler / PVC
          _buildKlinikKarti(
            baslik: 'VENTRİKÜLER ARİTMİLER / SIK PVC',
            icerik:
                '• Bigemini, couplets, triplets, R-on-T veya non-sustained VT varlığında:\n'
                '• LİDOKAİN: 1 - 1.5 mg/kg IV bolus veya\n'
                '• AMİODARON: 150 mg IV (%5 Dekstroz içinde 10 dakikada infüzyon).',
            renk: Colors.deepOrangeAccent,
            ikon: Icons.electric_bolt,
            butonMetni: 'Taşikardi Algoritmasına Git',
            onButonTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TasikardiYonetimiSayfasi(),
                ),
              );
            },
          ),
          const SizedBox(height: 10),

          // Kart 3: Bradiaritmi
          _buildKlinikKarti(
            baslik: 'BRADİARİTMİ',
            icerik: '• Kalp hızı yetersiz ve hipoperfüzyon bulguları varsa Atropin ve Pacing desteği uygulayın.',
            renk: Colors.tealAccent,
            ikon: Icons.arrow_downward,
            butonMetni: 'Bradikardi Algoritmasına Git',
            onButonTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BradikardiYonetimiSayfasi(),
                ),
              );
            },
          ),
          const SizedBox(height: 10),

          // Kart 4: Taşiaritmi
          _buildKlinikKarti(
            baslik: 'TAŞİARİTMİ',
            icerik: '• Hızlı nabızlı ritimlerde anstabiliteye göre medikal tedavi veya Senkronize Kardiyoversiyon uygulayın.',
            renk: Colors.pinkAccent,
            ikon: Icons.arrow_upward,
            butonMetni: 'Taşikardi Algoritmasına Git',
            onButonTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TasikardiYonetimiSayfasi(),
                ),
              );
            },
          ),
          const SizedBox(height: 10),

          // Kart 5: Hipo - Hiperglisemi
          _buildKlinikKarti(
            baslik: 'HİPO / HİPERGLİSEMİ',
            icerik:
                '• Kan şekerini ölçün.\n'
                '• Hipoglisemiden kesinlikle kaçının (< 60 mg/dL ise Dekstroz infüzyonu).\n'
                '• Hedef kan şekeri: < 180 mg/dL (140-180 mg/dL arası tutulmalıdır).',
            renk: Colors.cyanAccent,
            ikon: Icons.bloodtype,
            butonMetni: null,
            onButonTap: null,
          ),
          const SizedBox(height: 10),

          // Kart 6: Nöbet / Konvülsiyon
          _buildKlinikKarti(
            baslik: 'NÖBET / KONVÜLSİYON',
            icerik:
                '• Serebral oksijen tüketimini 4 kat artırır, derhal kontrol altına alınmalıdır.\n'
                '• DİAZEPAM: 0.25 mg/kg (maks. 5-10 mg yavaş IV puşe) veya\n'
                '• MİDAZOLAM: 0.1 - 0.2 mg/kg IV.',
            renk: Colors.purpleAccent,
            ikon: Icons.psychology,
            butonMetni: null,
            onButonTap: null,
          ),
          const SizedBox(height: 14),

          // Arrest Tekrarı Buton Bloğu
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF2B1515),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.redAccent, width: 1.5),
            ),
            child: Column(
              children: [
                const Text(
                  'YENİDEN ARREST GELİŞİRSE:',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KardiyakArrestSayfasi(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.flash_on,
                    color: Colors.white,
                    size: 18,
                  ),
                  label: const Text(
                    'Arrest Algoritmasına Git',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB71C1C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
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

  Widget _buildKlinikKarti({
    required String baslik,
    required String icerik,
    required Color renk,
    required IconData ikon,
    String? butonMetni,
    VoidCallback? onButonTap,
  }) {
    return Container(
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
                  baslik,
                  style: TextStyle(
                    color: renk,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            icerik,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              height: 1.4,
            ),
          ),
          if (butonMetni != null && onButonTap != null) ...[
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: onButonTap,
                icon: const Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: Colors.white,
                ),
                label: Text(
                  butonMetni,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: renk.withValues(alpha: 0.3),
                  side: BorderSide(color: renk),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
            ),
          ],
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
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const Divider(color: Colors.white24, height: 14),
        Text(
          detay,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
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
}

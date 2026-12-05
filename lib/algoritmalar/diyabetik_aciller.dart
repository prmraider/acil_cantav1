import 'package:flutter/material.dart';

class DiyabetikAcillerSayfasi extends StatefulWidget {
  const DiyabetikAcillerSayfasi({super.key});

  @override
  State<DiyabetikAcillerSayfasi> createState() =>
      _DiyabetikAcillerSayfasiState();
}

class _DiyabetikAcillerSayfasiState extends State<DiyabetikAcillerSayfasi> {
  String _seciliGrup = 'Yetişkin'; // 'Yetişkin', 'Çocuk'
  int _secim = 0; // 1: Hipoglisemi (Sol), 2: Hiperglisemi / DKA (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Diyabetik Aciller ($_seciliGrup)'),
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
            metin: '1. Acil Olgu Yönetimi (ABCDE)',
            detay:
                '• Havayolu açıklığını ve solunumu güvenceye alın.\n'
                '• Bilinç durumunu AVPU / GKS ile değerlendirin.\n'
                '• SpO₂ izlemi yapın, gerekirse O₂ desteği sağlayın.',
            renk: Colors.blueAccent,
            ikon: Icons.medical_services_outlined,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Kan Şekeri Ölçümü ve Damar Yolu',
            detay:
                '• Parmak ucundan kapiller KAN ŞEKERİ (KŞ) ölçümünü hemen yapın.\n'
                '• Damar yolunu açın (DAKŞ - açık kalacak şekilde).\n'
                '• Diyabet öyküsü, son insülin/ilaç dozu ve son beslenme saatini sorgulayın.',
            renk: Colors.indigoAccent,
            ikon: Icons.bloodtype,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Kan Şekeri (KŞ) Düzeyini Belirle'),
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
                          ? const Color(0xFFC62828)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 1 ? Colors.redAccent : Colors.white30,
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
                          'Hipoglisemi',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'KŞ < 60 mg/dL',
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
                          ? const Color(0xFFE65100)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 2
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
                          'Hiperglisemi',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'KŞ > 250 mg/dL (DKA/HHS)',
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
          if (_secim == 1) _buildHipoglisemiTedavi(),
          if (_secim == 2) _buildHiperglisemiTedavi(),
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
            'Hastane öncesinde hiperglisemik hastalara İNSÜLİN UYGULANMAZ! Hızlı hipokalemi ve serebral ödeme yol açabilir.',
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

  Widget _buildHipoglisemiTedavi() {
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
            '$_seciliGrup: HİPOGLİSEMİ TEDAVİSİ (KŞ < 60 mg/dL)',
            style: const TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '1. BİLİNÇ AÇIK VE YUTMA REFLEKSİ VARSA:\n'
                      '   • 15 - 20 g hızlı etkili oral glukoz (meyve suyu, şekerli su veya glukoz jeli).\n\n'
                      '2. BİLİNÇ KAPALI VEYA YUTAMIYORSA (IV ERİŞİM VAR):\n'
                      '   • %10 Dekstroz: 2 - 5 mL/kg (0.2 - 0.5 g/kg) IV yavaş infüzyon.\n'
                      '   • (Bebeklerde %10 Dekstroz 2 mL/kg tercih edilir; %20-%50 konsantrasyonlar damar hasarı riski nedeniyle sulandırılmalıdır).\n\n'
                      '3. DAMAR YOLU AÇILAMIYORSA:\n'
                      '   • GLUKAGON:\n'
                      '     - < 20 kg veya < 5 yaş: 0.5 mg IM / SC\n'
                      '     - ≥ 20 kg veya ≥ 5 yaş: 1.0 mg IM / SC\n\n'
                      '4. 10 - 15 dakika sonra KŞ tekrar ölçün; düzelme yoksa dozu tekrarlayın.'
                : '1. BİLİNÇ AÇIK VE KOOPERE İSE:\n'
                      '   • 15 - 20 g oral hızlı emilen karbonhidrat (şekerli su, meyve suyu veya oral jel) verin.\n'
                      '   • 15 dakika sonra KŞ tekrar ölçün (15/15 Kuralı).\n\n'
                      '2. BİLİNÇ KAPALI VEYA ORAL ALAMIYORSA (IV VAR):\n'
                      '   • %20 Dekstroz: 100 - 150 mL IV puşe / hızlı infüzyon veya\n'
                      '   • %10 Dekstroz: 150 - 250 mL IV infüzyon.\n'
                      '   • Hedef: KŞ > 80 - 100 mg/dL ve bilincin açılması.\n\n'
                      '3. DAMAR YOLU AÇILAMIYORSA:\n'
                      '   • GLUKAGON: 1 mg IM veya SC uygulayın.\n'
                      '   • Glukagon karaciğer glikojen depolarını boşaltarak etki eder (aç/kaşektik ve kronik alkolikte etkisi kısıtlı olabilir).\n\n'
                      '4. Bilinç açılınca kompleks karbonhidrat desteği verin.',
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

  Widget _buildHiperglisemiTedavi() {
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
            '$_seciliGrup: HİPERGLİSEMİ / DKA - HHS YÖNETİMİ',
            style: const TextStyle(
              color: Colors.orangeAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '1. KLİNİK BULGULAR: Kussmaul solunumu (derin ve hızlı solunum), aseton kokusu, karın ağrısı, dehidratasyon.\n'
                      '2. SIVI RESÜSİTASYONU:\n'
                      '   • Şok bulgusu yoksa: %0.9 NaCl 10 mL/kg IV 1 saatte infüzyon.\n'
                      '   • Belirgin şok bulgusu varsa: %0.9 NaCl 10 - 20 mL/kg bolus.\n'
                      '   • Aşırı hızlı hidrasyondan kaçının (pediatrik serebral ödem riski!).\n'
                      '3. İnsülin uygulama, acil nakli başlat.'
                : '1. KLİNİK TABLO:\n'
                      '   • DKA (Diyabetik Ketoasidoz): Kussmaul solunumu, nefeste aseton kokusu, bulantı/kusma, karın ağrısı, dehidratasyon.\n'
                      '   • HHS (Hiperosmolar Hiperglisemik Durum): İleri yaş, derin dehidratasyon, belirgin nörolojik bozukluk, KŞ sıklıkla > 600 mg/dL.\n\n'
                      '2. SIVI TEDAVİSİ (Temel Tedavi):\n'
                      '   • %0.9 NaCl (Serum Fizyolojik): İlk 1 saatte 1000 mL (10-15 mL/kg) IV infüzyon başlatın.\n'
                      '   • Kardiyovasküler veya böbrek yetmezliği öyküsü varsa sıvı hızını dikkatle ayarlayın.\n\n'
                      '3. KARDİYAK MONİTÖRİZASYON:\n'
                      '   • Potasyum dengesizliklerine bağlı aritmiler açısından EKG takibi sürdürün.\n\n'
                      '4. Hastaneye nakil sürecini başlatın.',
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

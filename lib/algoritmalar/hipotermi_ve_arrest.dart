import 'package:flutter/material.dart';

class HipotermiVeArrestSayfasi extends StatefulWidget {
  const HipotermiVeArrestSayfasi({super.key});

  @override
  State<HipotermiVeArrestSayfasi> createState() =>
      _HipotermiVeArrestSayfasiState();
}

class _HipotermiVeArrestSayfasiState extends State<HipotermiVeArrestSayfasi> {
  String _seciliGrup = 'Yetişkin';
  int _secim =
      0; // 1: Nabız Var / Hipotermi (Sol), 2: Hipotermik Arrest / KPR (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Hipotermi ve Arrest Yönetimi ($_seciliGrup)'),
        backgroundColor: const Color(0xFF0277BD),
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
            metin: '1. Islak Giysileri Çıkar ve Pasif/Aktif Isıt',
            detay:
                '• Islak giysileri hastayı sarsmadan ve keserek çıkarın.\n'
                '• Kuru battaniyeler ve termal alüminyum örtü (sarı kısım içe) ile örtün.\n'
                '• Gövdeyi ısıtın (Sadece ekstremiteleri ısıtırsanız soğuk kan kalbe dönüp VF\'yi tetikler - "Afterdrop").\n'
                '• Isıtılmış, nemlendirilmiş O₂ ve ısıtılmış (40-42°C) IV sıvılar verin.',
            renk: Colors.lightBlueAccent,
            ikon: Icons.ac_unit,
          ),
          _buildAsagiOk(),

          _buildKararKutusu(
            'Dolaşım ve Nabız Kontrolü (60 Saniye Değerlendir)',
          ),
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
                          ? const Color(0xFF01579B)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 1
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
                          'Nabız Var',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Hafif / Derin Hipotermi',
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
                          'Hipotermik Arrest',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Modifiye Resüsitasyon',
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
          if (_secim == 1) _buildHipotermiTedavi(),
          if (_secim == 2) _buildHipotermikArrestTedavi(),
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
            'Kural: "Hasta ılık ve ölü olana kadar ölü kabul edilmez!" Vücut ısısı > 32-35°C olmadan resüsitasyonu sonlandırmayın.',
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

  Widget _buildHipotermiTedavi() {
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
            'NABIZLI HİPOTERMİ PROTOKOLÜ',
            style: TextStyle(
              color: Colors.lightBlueAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. HAFİF HİPOTERMİ (32 - 35°C): Pasif dış ısıtma (battaniye, ılık ortam, ılık şekerli içecekler).\n'
            '2. ORTA / DERİN HİPOTERMİ (< 32°C):\n'
            '   • Aktif dış ve iç ısıtma (ısıtmalı örtüler, 40-42°C IV SF).\n'
            '   • Hastayı çok nazik hareket ettirin (kaba hareketler soğuk kalpte VF tetikler!).\n'
            '   • Bradikardi fizyolojiktir, hasta ısınana kadar Atropin ve Pacing uygulamayın.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildHipotermikArrestTedavi() {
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
            'HİPOTERMİK ARREST / MODİFİYE KPR',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. Vücut Sıcaklığı < 30°C İse:\n'
            '   • Defibrilasyon: Şoklanabilir ritimde (VF) en fazla 3 ŞOK verin. Yanıt yoksa ısı > 30°C olana kadar şoklamayı erteleyin.\n'
            '   • İlaçlar: ADRENALİN ve AMİODARON VERMEYİN (İlaçlar metabolize edilemez, birikir ve toksik olur).\n\n'
            '2. Vücut Sıcaklığı 30 - 35°C İse:\n'
            '   • Standart ilaç aralıklarını iki katına çıkarın (Adrenalin 3-5 dk yerine 6-10 dakikada bir).\n\n'
            '3. Kesintisiz KPR ve aktif ısıtma ile ECMO / ECLS olan merkeze acil nakledin.',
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

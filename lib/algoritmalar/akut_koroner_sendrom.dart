import 'package:flutter/material.dart';

class AkutKoronerSendromSayfasi extends StatefulWidget {
  const AkutKoronerSendromSayfasi({super.key});

  @override
  State<AkutKoronerSendromSayfasi> createState() =>
      _AkutKoronerSendromSayfasiState();
}

class _AkutKoronerSendromSayfasiState extends State<AkutKoronerSendromSayfasi> {
  String _seciliGrup = 'Yetişkin';
  int _secilenTip = 0; // 1: STEMI (Sol), 2: NSTEMI / Kararsız AP (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Akut Koroner Sendrom ($_seciliGrup)'),
        backgroundColor: const Color(0xFFB71C1C),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 2'li Yaş Grubu Seçici (Mavi Yetişkin | Pembe Çocuk)
          _buildGrupSecici(),
          const SizedBox(height: 12),
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: 'ABCDE Uygula, SpO₂ < %90 ise O₂ ver, Damar yolu aç',
            renk: Colors.blueAccent,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '10 Dakika İçinde 12 Derivasyonlu EKG Çek ve Yorumla',
            renk: Colors.cyanAccent,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: 'Asetilsalisilik Asit (Aspirin): 300 mg oral çiğnet',
            renk: Colors.indigoAccent,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('12 D. EKG Bulgusu ve Klinik Tablo'),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secilenTip = 1),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: _secilenTip == 1
                          ? const Color(0xFFB71C1C)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secilenTip == 1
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
                          'STEMI',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'ST Yükselmesi / Yeni LBBB',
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
                  onTap: () => setState(() => _secilenTip = 2),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: _secilenTip == 2
                          ? const Color(0xFF0D47A1)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secilenTip == 2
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
                          'NSTEMI / USAP',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'ST Çökmesi / T Negatifliği',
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
          if (_secilenTip == 1) _buildStemiTedavi(),
          if (_secilenTip == 2) _buildNstemiTedavi(),
          if (_secilenTip == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  '↳ Tedavi protokolünü görmek için yukarıdaki sol veya sağ kartı seçin',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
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
          // Mavi Yetişkin
          Expanded(
            child: InkWell(
              onTap: () => setState(() {
                _seciliGrup = 'Yetişkin';
                _secilenTip = 0;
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
          // Pembe Çocuk
          Expanded(
            child: InkWell(
              onTap: () => setState(() {
                _seciliGrup = 'Çocuk';
                _secilenTip = 0;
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

  Widget _buildStemiTedavi() {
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
            'STEMI PROTOKOLÜ (ACİL ANJİYO PLANI)',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. Derhal SKKM ile iletişime geçerek Primer PKG (Anjiyo) merkezine doğrudan nakil bildirimi yapın.\n'
            '2. NİTRAT (İsordil 5 mg SL): Sistolik KB > 100 mmHg ise verin (5 dk arayla en fazla 3 kez).\n'
            '   • DİKKAT: Sağ Ventrikül MI (V3R-V4R) ve PDE-5 inhibitörü kullanımında KONTRENDİKE!\n'
            '3. AĞRI VE ANKSİYETE: Refrakter ağrıda Fentanil (1 mcg/kg IV) veya Morfin (2-4 mg IV) uygulayın.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildNstemiTedavi() {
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
            'NSTEMI / KARARSIZ ANJİNA PROTOKOLÜ',
            style: TextStyle(
              color: Colors.lightBlueAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. Kardiyak monitörizasyon ve seri EKG takibi sürdürün.\n'
            '2. Göğüs ağrısı devam ediyorsa tansiyon kontrolüyle Nitrat (5 mg SL) ve opioid uygulayın.\n'
            '3. Koroner yoğun bakım ünitesi bulunan uygun hastaneye nakledin.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildAkisKutusu({required String metin, required Color renk}) =>
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: renk, width: 1.5),
        ),
        child: Text(
          metin,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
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

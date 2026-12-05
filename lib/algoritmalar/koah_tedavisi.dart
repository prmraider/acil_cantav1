import 'package:flutter/material.dart';

class KoahTedavisiSayfasi extends StatefulWidget {
  const KoahTedavisiSayfasi({super.key});

  @override
  State<KoahTedavisiSayfasi> createState() => _KoahTedavisiSayfasiState();
}

class _KoahTedavisiSayfasiState extends State<KoahTedavisiSayfasi> {
  String _seciliGrup = 'Yetişkin';
  int _secilenDurum = 0; // 1: Hafif/Orta (Sol), 2: Ciddi Sıkıntı (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('KOAH / Amfizem ($_seciliGrup)'),
        backgroundColor: const Color(0xFF00695C),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildGrupSecici(),
          const SizedBox(height: 12),
          _buildNakilBanner(),
          const SizedBox(height: 12),

          if (_seciliGrup != 'Yetişkin') ...[
            _buildPediatrikUyarisi(),
          ] else ...[
            _buildAkisKutusu(
              metin: 'Acil olgu yönetimini uygula (ABCDE)',
              renk: const Color(0xFF1E88E5),
              ikon: Icons.medical_services_outlined,
            ),
            _buildAsagiOk(),

            _buildAkisKutusu(
              metin: 'Havayolu, solunum ve dolaşımı değerlendir; hastayı rahat ettiği pozisyonda bırak',
              renk: const Color(0xFF00897B),
              ikon: Icons.airline_seat_recline_normal,
            ),
            _buildAsagiOk(),

            _buildAkisKutusu(
              metin: 'Nazal kanül ile 2 - 6 L/dk kontrollü O₂ başla (Hedef SpO₂: %88 - %92)',
              renk: const Color(0xFF3949AB),
              ikon: Icons.air,
            ),
            _buildAsagiOk(),

            _buildAkisKutusu(
              metin: 'Damar yolunu aç (DAKŞ)',
              renk: const Color(0xFF5E35B1),
              ikon: Icons.colorize,
            ),
            _buildAsagiOk(),

            _buildKararKutusu('Solunum Yetersizliği ve Sıkıntı Derecesi'),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _secilenDurum = 1),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: _secilenDurum == 1
                            ? const Color(0xFFE65100)
                            : const Color(0xFF263238),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _secilenDurum == 1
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
                            'Hafif / Orta Atak',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                    onTap: () => setState(() => _secilenDurum = 2),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: _secilenDurum == 2
                            ? const Color(0xFFB71C1C)
                            : const Color(0xFF263238),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _secilenDurum == 2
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
                            'Ciddi Sıkıntı / Koma',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            if (_secilenDurum == 1) _buildHafifOrtaTedavi(),
            if (_secilenDurum == 2) _buildCiddiDurumTedavi(),
            if (_secilenDurum == 0)
              const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 18.0),
                  child: Text(
                    '↳ Tedavi protokolünü görmek için yukarıdaki sol veya sağ kartı seçin',
                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                ),
              ),

            const SizedBox(height: 16),
            _buildOnemliNot(
              'Yüksek akımlı O₂ hipoksik solunum uyarısını baskılayabilir, SpO₂ %88-92 aralığını aşmayın.',
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildGrupSecici() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: ['Yetişkin', 'Çocuk', 'Yenidoğan'].map((grup) {
          final bool secili = _seciliGrup == grup;
          return Expanded(
            child: InkWell(
              onTap: () => setState(() {
                _seciliGrup = grup;
                _secilenDurum = 0;
              }),
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: secili ? const Color(0xFF00695C) : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  grup,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: secili ? Colors.white : Colors.white60,
                    fontWeight: secili ? FontWeight.bold : FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPediatrikUyarisi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purpleAccent, width: 1.5),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pediatrik / Yenidoğan Bilgilendirmesi',
            style: TextStyle(
              color: Colors.purpleAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            'KOAH yetişkinlere özgü kronik bir tablodur. Çocuk ve yenidoğanlarda bronkospazm ve solunum sıkıntısı durumunda Astım, Bronşiyolit veya Krup protokollerini inceleyiniz.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildHafifOrtaTedavi() {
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
            'HAFİF / ORTA KOAH ATAĞI',
            style: TextStyle(
              color: Colors.orangeAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '• SALBUTAMOL: İnhaler ile 2 - 4 puf veya nebülizatör ile 2.5 mg (1 nebül) verin.\n'
            '• İPRATROPİUM BROMÜR: 500 mcg nebül Salbutamol ile kombine edin.\n'
            '• 5 - 10 dakikada bir klinik durumu tekrar değerlendirin.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildCiddiDurumTedavi() {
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
            'CİDDİ SOLUNUM SIKINTISI / BİLİNÇ BULANIKLIĞI',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '• Bilinç açık ve tolere edebiliyorsa NIMV (CPAP / BiPAP) desteği uygulayın.\n'
            '• Solunum çabası yetersizleşir veya bilinç kaybı gelişirse:\n'
            '  -> Balon-Valf-Maske ile asiste edin.\n'
            '  -> Vakit kaybetmeden Endotrakeal Entübasyon uygulayın.\n'
            '• Kardiyak monitörizasyonu sürekli sürdürün.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildAkisKutusu({
    required String metin,
    required Color renk,
    required IconData ikon,
  }) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    decoration: BoxDecoration(
      color: const Color(0xFF1E1E1E),
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: renk, width: 1.5),
    ),
    child: Row(
      children: [
        Icon(ikon, color: renk, size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            metin,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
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
      color: const Color(0xFF00332C),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.tealAccent),
    ),
    child: Center(
      child: Text(
        metin,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.tealAccent,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

import 'package:flutter/material.dart';

class KardiyakArrestSayfasi extends StatefulWidget {
  final String baslangicGrubu;
  const KardiyakArrestSayfasi({super.key, this.baslangicGrubu = 'Yetişkin'});

  @override
  State<KardiyakArrestSayfasi> createState() => _KardiyakArrestSayfasiState();
}

class _KardiyakArrestSayfasiState extends State<KardiyakArrestSayfasi> {
  late String _seciliGrup;
  int _secilenRitimTipi = 0; // 0: Seçim yok, 1: Şoklanamaz, 2: Şoklanabilir

  @override
  void initState() {
    super.initState();
    _seciliGrup = widget.baslangicGrubu;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Kardiyak Arrest ($_seciliGrup)'),
        backgroundColor: const Color(0xFFB71C1C),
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
            metin: 'Bilinç kapalı, solunum yok veya agonal (gasping) ise derhal KPR başlat!',
            renk: Colors.redAccent,
            ikon: Icons.warning_amber_rounded,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: _seciliGrup == 'Çocuk'
                ? '15:2 KPR (İki kurtarıcı) veya 30:2 (Tek kurtarıcı)'
                : '30:2 KPR (100 - 120/dk bası hızı, 5 - 6 cm derinlik)',
            renk: Colors.indigoAccent,
            ikon: Icons.favorite,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: 'Defibrilatör / Monitör bağla ve ritmi değerlendir',
            renk: Colors.tealAccent,
            ikon: Icons.monitor_heart,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('RİTİM ANALİZİ VE KARAR NOKTASI'),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secilenRitimTipi = 1),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _secilenRitimTipi == 1
                          ? const Color(0xFFC62828)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secilenRitimTipi == 1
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
                              size: 20,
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
                        SizedBox(height: 6),
                        Text(
                          'Şoklanamaz Ritim',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Asistoli / NEA',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secilenRitimTipi = 2),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _secilenRitimTipi == 2
                          ? const Color(0xFF0D47A1)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secilenRitimTipi == 2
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
                              size: 20,
                            ),
                          ],
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Şoklanabilir Ritim',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'VF / Nabızsız VT',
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

          if (_secilenRitimTipi == 1) _buildSoklanamazTedavi(),
          if (_secilenRitimTipi == 2) _buildSoklanabilirTedavi(),
          if (_secilenRitimTipi == 0)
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
          _buildDortHveDortT(),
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
                _secilenRitimTipi = 0;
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
                _secilenRitimTipi = 0;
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

  Widget _buildSoklanamazTedavi() {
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
          Row(
            children: [
              const Icon(Icons.flash_off, color: Colors.redAccent, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '$_seciliGrup: ASİSTOLİ / NEA PROTOKOLÜ',
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 20),
          _buildMadde('1. Kesintisiz Kaliteli KPR:', isBold: true),
          _buildMadde(
            '• Vakit kaybetmeden göğüs basısına ve ventilasyona devam edin.',
          ),
          _buildMadde('• Her 2 dakikada bir ritim ve nabız kontrolü yapın.'),
          const SizedBox(height: 8),
          _buildMadde('2. İlaç Yönetimi (Adrenalin):', isBold: true),
          _buildMadde(
            isCocuk
                ? '• Adrenalin: 0.01 mg/kg (0.1 mL/kg 1:10.000\'lik) IV/IO en erken sürede verilir, 3-5 dk arayla tekrarlanır.'
                : '• ADRENALİN 1 mg IV/IO: En erken sürede uygulayın, her 3-5 dakikada bir tekrarlayın.',
          ),
          const SizedBox(height: 8),
          _buildMadde('3. Kritik Eylem:', isBold: true),
          _buildMadde(
            '• Ritim şoklanabilir hale dönerse sağdaki VF/nVT protokolüne geçin.',
          ),
          _buildMadde(
            '• Geri döndürülebilir nedenleri (4H - 4T) araştırın ve düzeltin.',
          ),
        ],
      ),
    );
  }

  Widget _buildSoklanabilirTedavi() {
    final bool isCocuk = _seciliGrup == 'Çocuk';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.lightBlueAccent, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bolt, color: Colors.lightBlueAccent, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '$_seciliGrup: VF / NABIZSIZ VT PROTOKOLÜ',
                  style: const TextStyle(
                    color: Colors.lightBlueAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 20),
          _buildMadde('1. Defibrilasyon (1. Şok):', isBold: true),
          _buildMadde(
            isCocuk
                ? '• 4 J/kg enerji ile 1 ŞOK verin. Nabız bakmadan derhal 2 dakika KPR yapın.'
                : '• 1 ŞOK verin (Bifazik: 120-200 J, Monofazik: 360 J). Nabız bakmadan hemen 2 dakika KPR yapın.',
          ),
          const SizedBox(height: 8),
          _buildMadde('2. İkinci ve Üçüncü Şok Döngüsü:', isBold: true),
          _buildMadde(
            '• 2 dk sonra ritim devam ediyorsa 2. ŞOK verin, ardından 2 dk KPR.',
          ),
          _buildMadde(
            '• 3. ŞOK sonrası KPR sırasında ADRENALİN ve AMİODARON uygulayın.',
          ),
          const SizedBox(height: 8),
          _buildMadde('3. İlaç Dozları:', isBold: true),
          _buildMadde(
            isCocuk
                ? '• Adrenalin: 0.01 mg/kg IV/IO (3. şok sonrası, 3-5 dk arayla).\n• Amiodaron: 5 mg/kg IV/IO (3. şok sonrası bolus; dirençli olguda 5. şokta tekrar).'
                : '• Adrenalin: 1 mg IV/IO (3. şok sonrası, 3-5 dk arayla).\n• Amiodaron: 300 mg IV/IO bolus (3. şok sonrası; dirençli olguda 5. şok sonrası ek 150 mg).',
          ),
        ],
      ),
    );
  }

  Widget _buildDortHveDortT() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF263238),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.tealAccent, width: 1.5),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'GERİ DÖNDÜRÜLEBİLİR NEDENLERİ UNUTMA (4H - 4T)',
            style: TextStyle(
              color: Colors.tealAccent,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
          SizedBox(height: 6),
          Text(
            '4H: Hipoksi, Hipovolemi, Hipo/Hiperkalemi & Hipoglisemi, Hipotermi\n'
            '4T: Tansiyon pnömotoraks, Tamponad, Toksinler, Tromboz (Koroner/Pulmoner)',
            style: TextStyle(color: Colors.white, fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildMadde(String metin, {bool isBold = false}) => Padding(
    padding: const EdgeInsets.only(bottom: 4.0),
    child: Text(
      metin,
      style: TextStyle(
        color: isBold ? Colors.white : Colors.white70,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
        fontSize: 13.5,
        height: 1.35,
      ),
    ),
  );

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

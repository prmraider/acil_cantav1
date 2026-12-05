import 'package:flutter/material.dart';

class AstimTedavisiSayfasi extends StatefulWidget {
  final String baslangicGrubu;
  const AstimTedavisiSayfasi({super.key, this.baslangicGrubu = 'Yetişkin'});

  @override
  State<AstimTedavisiSayfasi> createState() => _AstimTedavisiSayfasiState();
}

class _AstimTedavisiSayfasiState extends State<AstimTedavisiSayfasi> {
  late String _seciliGrup;
  int _secilenAtakTipi = 0; // 0: Seçim yok, 1: Hafif/Orta, 2: Ağır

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
        title: Text('Astım Akış Şeması ($_seciliGrup)'),
        backgroundColor: const Color(0xFF1B5E20),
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
            metin: 'Acil olgu yönetimini uygula',
            renk: const Color(0xFF1E88E5),
            ikon: Icons.medical_services_outlined,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: 'Hastayı rahat ettiği pozisyona getir',
            renk: const Color(0xFF00897B),
            ikon: Icons.airline_seat_recline_normal,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: _seciliGrup == 'Yetişkin'
                ? 'SpO₂ > %93 olacak şekilde titre ederek oksijen ver\n(Gerekirse solunumu PBV ile destekle)'
                : 'SpO₂ %94-98 olacak şekilde geri solumasız maske ile 10 L/dk O₂ ver\n(Bilinç/tonus kaybında PBV uygula)',
            renk: const Color(0xFF3949AB),
            ikon: Icons.air,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: 'Damar yolu aç (DAKŞ)',
            renk: const Color(0xFF5E35B1),
            ikon: Icons.colorize,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Atağın derecesini belirle ($_seciliGrup)'),
          const SizedBox(height: 12),

          // Sol / Sağ Seçim Kartları
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secilenAtakTipi = 1),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _secilenAtakTipi == 1
                          ? const Color(0xFFE65100)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secilenAtakTipi == 1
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
                          'Hafif / Orta Atak',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secilenAtakTipi = 2),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _secilenAtakTipi == 2
                          ? const Color(0xFFB71C1C)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secilenAtakTipi == 2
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
                              size: 20,
                            ),
                          ],
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Ağır Atak',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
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

          if (_secilenAtakTipi == 1) _buildHafifOrtaTedavi(),
          if (_secilenAtakTipi == 2) _buildAgirTedavi(),
          if (_secilenAtakTipi == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18.0),
                child: Text(
                  '↳ Tedavi dozlarını görmek için sol veya sağ kartı seçin',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ),
            ),

          const SizedBox(height: 16),
          _buildOnemliNot(
            'Klinik durumu sürekli izleyin; düzelme olmazsa bir üst basamağa geçin.',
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
                _secilenAtakTipi = 0;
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
                _secilenAtakTipi = 0;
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

  Widget _buildHafifOrtaTedavi() {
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
          Row(
            children: [
              const Icon(
                Icons.check_circle_outline,
                color: Colors.orangeAccent,
                size: 22,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '$_seciliGrup: HAFİF / ORTA ATAK TEDAVİSİ',
                  style: const TextStyle(
                    color: Colors.orangeAccent,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white24, height: 20),
          _buildMadde('Salbutamol (KEBA):', isBold: true),
          _buildMadde(
            isCocuk
                ? '• Nebülizatör ile 0.15 mg/kg/doz (Min: 2.5 mg, Maks: 5 mg).\n  İnhaler ile: 4-8 puf (spacer ile) (4 yaş altı: 2-4 puf).'
                : '• İnhaler ile 2 - 4 puf veya nebülizatör ile 2.5 - 5 mg (1 nebül) uygulayın.',
          ),
          const SizedBox(height: 8),
          _buildMadde('İpratropium Bromür (Atrovent):', isBold: true),
          _buildMadde(
            isCocuk
                ? '• < 20 kg: 250 mcg/doz nebül\n• ≥ 20 kg: 500 mcg/doz nebül (Salbutamol ile kombine edilebilir).'
                : '• 500 mcg nebül Salbutamol ile kombine olarak verilir.',
          ),
          const SizedBox(height: 8),
          _buildMadde('Sistemik Kortikosteroid:', isBold: true),
          _buildMadde(
            isCocuk
                ? '• Metilprednizolon: 1 - 2 mg/kg IV (Maksimum 60 mg/gün).'
                : '• Metilprednizolon: 1 - 2 mg/kg IV puşe (Maks: 60 - 80 mg).',
          ),
        ],
      ),
    );
  }

  Widget _buildAgirTedavi() {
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
              const Icon(Icons.warning, color: Colors.redAccent, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '$_seciliGrup: AĞIR ATAK TEDAVİSİ',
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
          _buildMadde('Agresif Kombine Bronkodilatör:', isBold: true),
          _buildMadde(
            isCocuk
                ? '• Salbutamol (0.15 mg/kg) + İpratropium Bromür kombine nebül. Yanıtsız ise aralıksız sürekli nebül.'
                : '• Salbutamol 5 mg + İpratropium Bromür 500 mcg nebül aralıksız sürdürülür.',
          ),
          const SizedBox(height: 8),
          _buildMadde('Sistemik Kortikosteroid:', isBold: true),
          _buildMadde(
            isCocuk
                ? '• Metilprednizolon 2 mg/kg IV puşe (Maks: 60 mg).'
                : '• Metilprednizolon 1 - 2 mg/kg IV puşe.',
          ),
          const SizedBox(height: 8),
          _buildMadde(
            'Dirençli Olgularda Magnezyum & Adrenalin:',
            isBold: true,
          ),
          _buildMadde(
            isCocuk
                ? '• Magnezyum Sülfat (%15): 40 - 50 mg/kg (Maks: 2 g) 100 mL SF içinde 20 dakikada IV.\n• Yanıtsız ise: Adrenalin (1:1000) 0.01 mg/kg (Maks: 0.3 mg) IM.'
                : '• Magnezyum Sülfat (%15): 2 g, 100 mL SF içinde 20 dk IV infüzyon.\n• Adrenalin: 0.01 mg/kg (Maks 0.3-0.5 mg) IM.',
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
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.alt_route, color: Colors.cyanAccent, size: 22),
        const SizedBox(width: 10),
        Text(
          metin,
          style: const TextStyle(
            color: Colors.cyanAccent,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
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

import 'package:flutter/material.dart';

class TasikardiYonetimiSayfasi extends StatefulWidget {
  const TasikardiYonetimiSayfasi({super.key});

  @override
  State<TasikardiYonetimiSayfasi> createState() =>
      _TasikardiYonetimiSayfasiState();
}

class _TasikardiYonetimiSayfasiState extends State<TasikardiYonetimiSayfasi> {
  String _seciliGrup = 'Yetişkin';
  int _secim = 0; // 1: Stabil (Sol), 2: Anstabil (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Taşikardi Yönetimi ($_seciliGrup)'),
        backgroundColor: const Color(0xFFC2185B),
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
            metin: 'ABCDE Uygula, Oksijen ver, Damar yolu aç, 12 Derivasyonlu EKG çek',
            renk: Colors.blueGrey,
          ),
          _buildAsagiOk(),

          _buildKararKutusu(
            'Anstabilite Kriterleri Var mı?\n(Hipotansiyon, Şok, İskemi, Bilinç Değişikliği, Akut Kalp Yetmezliği)',
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => setState(() => _secim = 1),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: _secim == 1
                          ? const Color(0xFF0288D1)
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
                          'Stabil Taşikardi',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Dar / Geniş QRS',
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
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: _secim == 2
                          ? const Color(0xFFC2185B)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 2 ? Colors.pinkAccent : Colors.white30,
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
                          'Anstabil Taşikardi',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Kardiyoversiyon',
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
          if (_secim == 1) _buildStabilTedavi(),
          if (_secim == 2) _buildAnstabilTedavi(),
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
          // Pembe Çocuk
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

  Widget _buildStabilTedavi() {
    final bool isCocuk = _seciliGrup == 'Çocuk' || _seciliGrup == 'Yenidoğan';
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
          Text(
            '$_seciliGrup: STABİL TAŞİKARDİ PROTOKOLÜ',
            style: const TextStyle(
              color: Colors.lightBlueAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? 'Çocuklarda Dar QRS (< 0.09 sn - SVT):\n'
                      '1. Vagal manevra: Yüze buz torbası uygulama (asla gözlere bası yapmayın).\n'
                      '2. ADENOZİN: 0.1 mg/kg IV hızlı puşe (Maks: 6 mg), ardından 5-10 mL SF yıkayın.\n'
                      '3. Yanıt yoksa 2. doz: 0.2 mg/kg IV (Maks: 12 mg).\n'
                      'Çocuklarda Geniş QRS (≥ 0.09 sn - VT): Amiodaron 5 mg/kg IV (20-60 dk infüzyon).'
                : '1. DAR QRS (< 0.12 sn - Düzenli SVT):\n'
                      '   • Vagal manevra uygulayın (Modifiye Valsalva).\n'
                      '   • ADENOZİN 6 mg IV hızlı bolus (ardından 20 mL SF puşe).\n'
                      '   • Dönmezse 1-2 dk sonra ADENOZİN 12 mg IV uygulayın veya adenozin yoksa  METOPROLOL 5mg IV 3 kez tekrarlanabilir veya DİLTİAZEM 0.25mg/kg iv ikinci doz 0.35 mg/kg IV etkisizse Kardiyoversiyon\n'
                      '2. GENİŞ QRS (≥ 0.12 sn - VT Şüphesi):\n'
                      '   • Monomorfik VT: AMİODARON 300 mg IV infüzyon (20-60 dk).\n'
                      '   • Polimorfik VT (Torsades): Magnezyum Sülfat 2 g IV.',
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

  Widget _buildAnstabilTedavi() {
    final bool isCocuk = _seciliGrup == 'Çocuk' || _seciliGrup == 'Yenidoğan';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.pinkAccent, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_seciliGrup: SENKRONİZE KARDİYOVERSİYON',
            style: const TextStyle(
              color: Colors.pinkAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? 'Çocuklarda Senkronize Kardiyoversiyon:\n'
                      '• Mümkünse sedasyon uygulayın (Midazolam 0.1 mg/kg).\n'
                      '• Defibrilatörde SYNC butonunu açın!\n'
                      '• Başlangıç Enerjisi: 0.5 - 1 J/kg.\n'
                      '• Yanıtsız ise: 2 J/kg enerji düzeyine çıkın.'
                : '1. Bilinç açıksa sedasyon uygulayın (Midazolam 2.5-5 mg IV).\n'
                      '2. SYNC (Senkron) modunu mutlaka aktif hale getirin!\n'
                      '3. Enerji Seviyeleri:\n'
                      '   • Dar Düzenli (SVT / A. Flutter): 100 J\n'
                      '   • Dar Düzensiz (A. Fibrilasyon): 200 J Bifazik\n'
                      '   • Geniş Düzenli (Monomorfik VT): 100 J\n'
                      '   • Polimorfik VT: SYNC tutmaz, asenkron DEFİBRİLASYON şoku verin!',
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
    child: Text(
      metin,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: Colors.cyanAccent,
        fontSize: 14,
        fontWeight: FontWeight.bold,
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

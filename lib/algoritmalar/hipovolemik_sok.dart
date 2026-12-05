import 'package:flutter/material.dart';

class HipovolemikSokSayfasi extends StatefulWidget {
  const HipovolemikSokSayfasi({super.key});

  @override
  State<HipovolemikSokSayfasi> createState() => _HipovolemikSokSayfasiState();
}

class _HipovolemikSokSayfasiState extends State<HipovolemikSokSayfasi> {
  String _seciliGrup = 'Yetişkin'; // 'Yetişkin', 'Çocuk'
  int _secim = 0; // 1: Kanamalı Şok (Hemorajik), 2: Kanamasız Sıvı Kaybı (Dehidratasyon/Yanık)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text('Hipovolemik Şok ($_seciliGrup)'),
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
            metin: '1. Acil Olgu Yönetimi (X-ABCDE)',
            detay:
                '• Dış kanama varsa doğrudan bası veya Turnike ile DERHAL durdurun.\n'
                '• Yüksek akımlı O₂ desteği sağlayın (Hedef SpO₂ > %94).\n'
                '• Hastayı düz yatırın, bacakları yükseltin (Şok pozisyonu - kafa/omurga travması yoksa).\n'
                '• Hipotermiden koruyun (Termal battaniye ile örtün).',
            renk: Colors.redAccent,
            ikon: Icons.security,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Damar Yolu Erişimi',
            detay:
                '• Mümkünse iki adet geniş lümenli (14-16G yetişkinde, çocukta yaşa uygun) IV hat açın.\n'
                '• 2 denemede açılamazsa gecikmeden İntraosseöz (IO) erişim sağlayın.',
            renk: Colors.indigoAccent,
            ikon: Icons.colorize,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Hipovoleminin Etyolojisini Belirle'),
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
                          ? const Color(0xFFB71C1C)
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
                          'Hemorajik Şok',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Travma / Kanama',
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
                          ? const Color(0xFF0D47A1)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 2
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
                          'Kanamasız Şok',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Kusma / İshal / Yanık',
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
          if (_secim == 1) _buildHemorajikTedavi(),
          if (_secim == 2) _buildKanamasizTedavi(),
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
            'Kanamalı şokta aşırı kristaloid yüklemesi pıhtılaşmayı bozarak kanamayı artırır; permisif hipotansiyonu gözetin.',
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

  Widget _buildHemorajikTedavi() {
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
            '$_seciliGrup: HEMORAJİK ŞOK TEDAVİSİ',
            style: const TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '1. Dış kanamayı doğrudan bası ve turnike ile durdurun.\n'
                      '2. SIVI RESÜSİTASYONU:\n'
                      '   • %0.9 NaCl veya Ringer Laktat: 20 mL/kg IV/IO hızlı bolus.\n'
                      '   • Klinik düzelme (nabız, kapiller dolum, mental durum) izleyin.\n'
                      '   • Yanıtsız ise 2. kez 20 mL/kg bolus verilebilir.\n'
                      '3. Kanama sürüyorsa ve şok tablosu devam ediyorsa transfüzyon hazırlığı olan merkeze acil nakil bildirin.'
                : '1. KANAMA KONTROLÜ: Turnike ve hemostatik pansuman uygulayın.\n'
                      '2. PERMİSİF HİPOTANSİYON HEDEFİ:\n'
                      '   • Hedef Sistolik KB: 80 - 90 mmHg (Kafa travması yoksa).\n'
                      '   • Kafa travması varsa hedef Sistolik KB ≥ 100-110 mmHg tutulmalıdır.\n'
                      '3. KONTROLLÜ SIVI VERİLİŞİ:\n'
                      '   • 250 - 500 mL ılık Ringer Laktat veya SF bolus verin, radyal nabız palpe edilince sıvıyı yavaşlatın.\n'
                      '4. TRANEXAMIC ACID (TXA):\n'
                      '   • Travma sonrası ilk 3 saatte ise 1 g TXA, 100 mL SF içinde 10 dakikada IV infüzyon uygulayın.',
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

  Widget _buildKanamasizTedavi() {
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
          Text(
            '$_seciliGrup: KANAMASIZ HİPOVOLEMİK ŞOK',
            style: const TextStyle(
              color: Colors.lightBlueAccent,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const Divider(color: Colors.white24, height: 16),
          Text(
            isCocuk
                ? '1. İleri dehidratasyon ve şok belirtileri varsa:\n'
                      '   • %0.9 NaCl: 20 mL/kg IV/IO 10-20 dakikada bolus infüzyon.\n'
                      '   • Gerekirse 20 mL/kg tekrarlayın (Maksimum 60 mL/kg kristaloid).\n'
                      '2. Akciğer seslerini ve hepatomegalik bulguları aralıklı dinleyin.'
                : '1. Hızlı kristaloid yüklemesi başlatın:\n'
                      '   • 1000 - 2000 mL dengeli kristaloid (Ringer Laktat veya SF) hızlı IV infüzyon.\n'
                      '2. Vital bulgular, periferik nabızlar ve kapiller geri dolumu sürekli takip edin.\n'
                      '3. Yanık kaynaklı ise Parkland formülüne göre sıvı resüsitasyonunu sürdürün.',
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

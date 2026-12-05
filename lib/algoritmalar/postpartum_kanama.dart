import 'package:flutter/material.dart';

class PostpartumKanamaSayfasi extends StatefulWidget {
  const PostpartumKanamaSayfasi({super.key});

  @override
  State<PostpartumKanamaSayfasi> createState() =>
      _PostpartumKanamaSayfasiState();
}

class _PostpartumKanamaSayfasiState extends State<PostpartumKanamaSayfasi> {
  int _secim = 0; // 1: Uterus Atonisi / Yumuşak Uterus (Sol), 2: Yırtık / Sert Uterus (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Postpartum Kanama'),
        backgroundColor: const Color(0xFFB71C1C),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: '1. Kanama Miktarı ve Şok Değerlendirmesi',
            detay:
                '• Vajinal doğum sonrası > 500 mL kanama postpartum kanama kabul edilir.\n'
                '• Geri solumasız maske ile 10-15 L/dk O₂ verin.\n'
                '• En az iki adet geniş (14-16G) IV damar yolu açın.\n'
                '• Şok veya aktif kanama varsa 2000 mL\'ye kadar %0.9 NaCl hızlı infüzyon verin.',
            renk: Colors.redAccent,
            ikon: Icons.bloodtype,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Uterus Tonusu ve Plasenta Durumu'),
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
                          'Uterus Yumuşak',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Uterus Atonisi',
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
                          ? const Color(0xFF4A148C)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 2
                            ? Colors.purpleAccent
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
                          'Uterus Sert / Kasılı',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Perine Yırtığı / Laserasyon',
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
          if (_secim == 1) _buildUterusAtonisiTedavi(),
          if (_secim == 2) _buildYirtikLaserasyonTedavi(),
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
            'Plasenta henüz ayrılmadıysa kordonu çekerek çıkarmaya çalışmayın; aşırı çekme akut uterus inversiyonuna ve şoka yol açar.',
          ),
        ],
      ),
    );
  }

  Widget _buildUterusAtonisiTedavi() {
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
            'UTERUS ATONİSİ PROTOKOLÜ (EK-2 ŞEMA)',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. EKSTERNAL UTERUS MASAJI:\n'
            '   • Uterus fundusunu iki elle dairesel ve sıkıca ovun (uterus sertleşene kadar).\n\n'
            '2. UTEROTONİK İLAÇ UYGULAMASI (Bakanlık Protokolü):\n'
            '   • OKSİTOSİN: 10 - 20 Ünite 500 mL SF içinde hızlı IV infüzyon veya 10 Ünite IM.\n'
            '   • Veya KARBETOSİN: 100 mcg / 1 mL IM veya IV yavaş (1 dakikada).\n'
            '   • Veya METİLERGOBREVİN: 0.2 mg IM (Hipertansif gebede KONTRENDİKE!).\n\n'
            '3. BİMANUEL UTERUS KOMPRESYONU:\n'
            '   • Kanama durmazsa: Bir el yumruk yapılıp vajinaya sokulur ve uterusun ön duvarına dayanır, diğer el karından uterusun arka duvarını kavrar ve sıkıştırır.\n'
            '   • Nakil boyunca bimanuel basıyı sürdürün.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildYirtikLaserasyonTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purpleAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PERİNE VE DOĞUM KANALI YIRTIKLARI',
            style: TextStyle(
              color: Colors.purpleAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. Uterus sert ve kasılı olmasına rağmen aktif parlak kırmızı kanama devam ediyorsa perine, vajen veya serviks yırtığı düşünülmelidir.\n'
            '2. LOKAL BASI: Perine ve vajen girişinde kanayan bölgeye steril tampon/pedlerle doğrudan kuvvetli bası uygulayın.\n'
            '3. Ayakları bir araya toplayıp kapalı tutun.\n'
            '4. Sıvı resüsitasyonunu sürdürerek ameliyathanesi bulunan kadın doğum merkezine nakledin.',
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

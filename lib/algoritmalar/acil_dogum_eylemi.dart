import 'package:flutter/material.dart';

class AcilDogumEylemiSayfasi extends StatefulWidget {
  const AcilDogumEylemiSayfasi({super.key});

  @override
  State<AcilDogumEylemiSayfasi> createState() => _AcilDogumEylemiSayfasiState();
}

class _AcilDogumEylemiSayfasiState extends State<AcilDogumEylemiSayfasi> {
  int _secim = 0; // 1: Doğum Başlamış / Baş Görünüyor (Sol), 2: Doğum Sonrası / Kordon & Plasenta (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Acil Doğum Eylemi'),
        backgroundColor: const Color(0xFF6A1B9A),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: '1. Doğumun Yakınlık Değerlendirmesi',
            detay:
                '• Kontraksiyon sıklığı: 2-3 dakikada bir geliyor ve 60 saniyeden uzun mu?\n'
                '• Anne rektal bası / ıkınma hissi tarifliyor mu?\n'
                '• Perine muayenesi yapın; baş taçlanması (crowning) varsa DOĞUMU BAŞLATIN.',
            renk: Colors.purpleAccent,
            ikon: Icons.pregnant_woman,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Doğum Ortamı ve Pozisyon Hazırlığı',
            detay:
                '• Ambulansı ısıtın (24-26°C), hava akımını kesin.\n'
                '• Doğum setini açın, steril eldiven ve örtüleri serin.\n'
                '• Anneyi sırtüstü, dizler bükük, kalçanın altına steril minder koyarak pozisyonlayın.',
            renk: Colors.indigoAccent,
            ikon: Icons.clean_hands,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Doğum Eylemi Aşaması'),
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
                          ? const Color(0xFF4A148C)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 1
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
                          'Bebek Doğuyor',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Baş & Omuz Manevrası',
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
                          ? const Color(0xFF00695C)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 2 ? Colors.tealAccent : Colors.white30,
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
                          'Doğum Sonrası',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Kordon & Plasenta',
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
          if (_secim == 1) _buildBebekDoguyorTedavi(),
          if (_secim == 2) _buildDogumSonrasiTedavi(),
          if (_secim == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  '↳ Detay görmek için yukarıdaki sol veya sağ kartı seçin',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ),
            ),

          const SizedBox(height: 16),
          _buildOnemliNot(
            'Bebeğin başı çıkarken ani patlayıcı doğumu önlemek için el ayasıyla kafatasının kemik kısmına nazikçe bası uygulayın (fontanellere basmayın).',
          ),
        ],
      ),
    );
  }

  Widget _buildBebekDoguyorTedavi() {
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
            'DOĞUM EYLEMİ BASAMAKLARI',
            style: TextStyle(
              color: Colors.purpleAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. BAŞIN ÇIKIŞI: Anneye kontraksiyon esnasında ıkınmasını söyleyin. Baş doğarken perineyi alttan steril pedle destekleyin.\n'
            '2. NUKAL KORDON KONTROLÜ: Baş doğar doğmaz parmağınızla boyun çevresini kontrol edin:\n'
            '   • Kordon gevşekse bebeğin başından/omzundan kaydırarak kurtarın.\n'
            '   • Kordon sıkıysa ve kaymıyorsa iki klemp koyup aradan kesin.\n'
            '3. OMUZLARIN DOĞUMU: Başın dış rotasyonunu bekleyin. Başı nazikçe aşağı yönlendirerek üst omzu, ardından yukarı kaldırarak alt omzu doğurtun.\n'
            '4. GÖVDE VE BACAKLAR: Gövde kayganlaşarak hızla çıkar; bebeği iki elinizle sıkıca kavrayın.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildDogumSonrasiTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.tealAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'KORDON KESİMİ VE PLASENTA DÖNEMİ',
            style: TextStyle(
              color: Colors.tealAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. KORDON KLEMPLEME:\n'
            '   • Bebek normalse en az 30 - 60 saniye bekleyin (gecikmiş kordon klempleme).\n'
            '   • 1. Klemp: Bebekten 10 cm uzağa takılır.\n'
            '   • 2. Klemp: İlk klempten 5 cm daha anne yönüne takılır.\n'
            '   • İki klempin ortasından steril bistüri/makas ile kordonu kesin.\n\n'
            '2. PLASENTA ÇIKIŞI:\n'
            '   • Plasentayı çıkarmak için kordonu ASLA ASILMAYIN (Uterus inversiyonu riski!).\n'
            '   • Spontan ayrılmasını bekleyin (genellikle 5-20 dk içinde ayrılır).\n'
            '   • Ayrılan plasentayı poşete koyup hastaneyle birlikte götürün.',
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

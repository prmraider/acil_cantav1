import 'package:flutter/material.dart';

import 'yenidogan_canlandirma.dart';

class NormalYenidoganBakimiSayfasi extends StatelessWidget {
  const NormalYenidoganBakimiSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Normal Yenidoğan Bakımı'),
        backgroundColor: const Color(0xFF6A1B9A),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: '1. Doğumda 3 Altın Soru',
            detay: '• Term (zamanında) mi?\n• Kas tonusu iyi (aktif/fleksiyonda) mi?\n• Solunumu var / ağlıyor mu?\n-> 3 soruya da EVET ise bebek sağlıklıdır; rutin bakıma geçin.',
            renk: Colors.purpleAccent,
            ikon: Icons.child_care,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '2. Kurulama ve Hipotermiden Koruma',
            detay:
                '• Bebeği ılık kuru havlularla baştan ayağa kurulayın.\n'
                '• Islanan ilk havluyu derhal uzaklaştırın.\n'
                '• Başına şapka takın (en büyük ısı kaybı baştan olur).\n'
                '• Vücut ısısını 36.5 - 37.5°C aralığında tutun.',
            renk: Colors.indigoAccent,
            ikon: Icons.thermostat,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '3. Anneyle Tensel Temas ve Emzirme',
            detay:
                '• Kordon klemplenene kadar ve sonrasında bebeği çıplak şekilde annenin göğsüne yatırın (cilt cilde temas).\n'
                '• Sırtını kuru ılık örtüyle örtün.\n'
                '• İlk 30-60 dakika içinde anne sütü emmesini destekleyin.',
            renk: Colors.tealAccent,
            ikon: Icons.favorite,
          ),
          _buildAsagiOk(),

          _buildAkisKutusu(
            metin: '4. Hava Yolu ve Ağız Temizliği',
            detay:
                '• Sağlıklı ağlayan bebekte rutin aspirasyon YAPILMAZ (vagal bradikardi riski!).\n'
                '• Sadece havayolunu tıkayan sekresyon varsa puar ile önce ağız, sonra burun aspire edilir.',
            renk: Colors.amberAccent,
            ikon: Icons.air,
          ),
          _buildAsagiOk(),

          _buildApgarKutusu(),
          const SizedBox(height: 14),

          // Canlandırma Gereksinimi Butonu
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const YenidoganCanlandirmaSayfasi(),
                ),
              );
            },
            icon: const Icon(Icons.flash_on, color: Colors.white),
            label: const Text(
              'Solunum Zayıf veya Kalp Hızı < 100 ise: NRP Canlandırmaya Git',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC62828),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApgarKutusu() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF263238),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.cyanAccent, width: 1.5),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.assessment, color: Colors.cyanAccent, size: 20),
              SizedBox(width: 8),
              Text(
                'APGAR SKORLAMASI (1. ve 5. Dakika)',
                style: TextStyle(
                  color: Colors.cyanAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            '• A (Görünüm/Renk): Gövde/ekstremite pembe (2), Gövde pembe/el-ayak mor (1), Tam soluk/mor (0)\n'
            '• P (Kalp Hızı): > 100/dk (2), < 100/dk (1), Yok (0)\n'
            '• G (Uyarana Yanıt): Ağlama/öksürük (2), Yüz buruşturma (1), Yanıtsız (0)\n'
            '• A (Kas Tonusu): Aktif hareketli (2), Hafif fleksiyon (1), Flask/Gevşek (0)\n'
            '• R (Solunum Eforu): Güçlü ağlama (2), Zayıf/düzensiz (1), Solunum yok (0)\n\n'
            '7 - 10 Puan: Normal Sağlıklı Bebek\n4 - 6 Puan: Orta Depresyon (Titre O₂ / PBV)\n0 - 3 Puan: Ciddi Depresyon (Tam Resüsitasyon)',
            style: TextStyle(color: Colors.white, fontSize: 12, height: 1.4),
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

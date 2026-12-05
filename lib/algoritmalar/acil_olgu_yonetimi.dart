import 'package:flutter/material.dart';

class AcilOlguYonetimiSayfasi extends StatelessWidget {
  const AcilOlguYonetimiSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Acil Olgu Yönetimi (Yetişkin)'),
        backgroundColor: const Color(0xFF1B5E20),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNakilBanner(),
          const SizedBox(height: 12),
          _buildAkisKutusu(
            metin: '1. Olay Yeri Güvenliği ve Triyaj',
            detay: 'Ekip ve hasta güvenliğini sağla. Çevre tehlikelerini kontrol et. Çoklu yaralanmada triyaj uygula.',
            renk: Colors.redAccent,
            ikon: Icons.security,
          ),
          _buildAsagiOk(),
          _buildAkisKutusu(
            metin: '2. Birincil Değerlendirme (X-ABCDE)',
            detay:
                'X: Masif dış kanama kontrolü (Turnike/Bası)\n'
                'A: Havayolu açıklığı ve servikal stabilizasyon\n'
                'B: Solunum ve SpO₂ izlemi (Gerekirse PBV)\n'
                'C: Dolaşım kontrolü, nabız, KGD, KB, IV/IO erişim\n'
                'D: Nörolojik değerlendirme (AVPU, GKS, Pupiller, Kan Şekeri)\n'
                'E: Hastayı soy ve hipotermiden koru',
            renk: Colors.indigoAccent,
            ikon: Icons.health_and_safety,
          ),
          _buildAsagiOk(),
          _buildAkisKutusu(
            metin: '3. İkincil Değerlendirme (SAMPLE)',
            detay:
                'S: Semptomlar ve şikayetler\n'
                'A: Alerjiler\n'
                'M: Kullandığı ilaçlar (Medications)\n'
                'P: Geçmiş tıbbi öykü (Past history)\n'
                'L: Son yediği/içtiği (Last meal)\n'
                'E: Olayın gelişimi ve ortam (Events)',
            renk: Colors.tealAccent,
            ikon: Icons.assignment_outlined,
          ),
          _buildAsagiOk(),
          _buildAkisKutusu(
            metin: '4. Vital Bulgular ve Monitörizasyon',
            detay: '12 Derivasyonlu EKG çek, Kan Basıncı, Solunum Sayısı, Nabız, Ateş ve EtCO₂ izlemi başlat.',
            renk: Colors.orangeAccent,
            ikon: Icons.monitor_heart,
          ),
          const SizedBox(height: 14),
          _buildOnemliNot(
            'Her klinik değişiklikte XABCDE birincil değerlendirmesini baştan tekrarlayın.',
          ),
        ],
      ),
    );
  }

  static Widget _buildAkisKutusu({
    required String metin,
    required String detay,
    required Color renk,
    required IconData ikon,
  }) {
    return Container(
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
  }

  static Widget _buildAsagiOk() => const Padding(
    padding: EdgeInsets.symmetric(vertical: 3),
    child: Center(
      child: Icon(Icons.arrow_downward, color: Colors.white54, size: 22),
    ),
  );

  static Widget _buildNakilBanner() => Container(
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

  static Widget _buildOnemliNot(String metin) => Container(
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

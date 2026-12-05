import 'package:flutter/material.dart';

class DogumKomplikasyonlariSayfasi extends StatefulWidget {
  const DogumKomplikasyonlariSayfasi({super.key});

  @override
  State<DogumKomplikasyonlariSayfasi> createState() =>
      _DogumKomplikasyonlariSayfasiState();
}

class _DogumKomplikasyonlariSayfasiState
    extends State<DogumKomplikasyonlariSayfasi> {
  int _secim =
      0; // 1: Göbek Kordonu Sarkması (Sol), 2: Makat & Ekstremite Geliş (Sağ)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text('Doğum Komplikasyonları'),
        backgroundColor: const Color(0xFFC2185B),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNakilBanner(),
          const SizedBox(height: 12),

          _buildAkisKutusu(
            metin: '1. Acil Durum Tespiti ve Anneye Bilgilendirme',
            detay:
                '• Kontraksiyonlar sırasında anneden IKINMAMASINI ve sık yüzeysel nefes almasını isteyin.\n'
                '• Yüksek akımlı O₂ verin (10 L/dk geri solumasız maske).\n'
                '• Derhal damar yolu açın (%0.9 NaCl veya Ringer Laktat 125 mL/saat).',
            renk: Colors.pinkAccent,
            ikon: Icons.warning_amber_rounded,
          ),
          _buildAsagiOk(),

          _buildKararKutusu('Geliş Anomalisini Belirle'),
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
                          ? const Color(0xFF880E4F)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 1 ? Colors.pinkAccent : Colors.white30,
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
                          'Kordon Sarkması',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Kordon Dışarıda / Nabız',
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
                          ? const Color(0xFFB71C1C)
                          : const Color(0xFF263238),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _secim == 2 ? Colors.redAccent : Colors.white30,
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
                          'Makat / Ekstremite',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Kol, Bacak veya Popo',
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
          if (_secim == 1) _buildKordonSarkmasiTedavi(),
          if (_secim == 2) _buildMakatEkstremiteTedavi(),
          if (_secim == 0)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  '↳ Acil manevrayı görmek için yukarıdaki sol veya sağ kartı seçin',
                  style: TextStyle(color: Colors.white54, fontSize: 13),
                ),
              ),
            ),

          const SizedBox(height: 16),
          _buildOnemliNot(
            'Kordon sarkmasında kordonu asla içeri İTMEYİN! Sıcak, nemli SF ile ıslatılmış gazlı bezle sarıp kurumasını ve spazmını önleyin.',
          ),
        ],
      ),
    );
  }

  Widget _buildKordonSarkmasiTedavi() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.pinkAccent, width: 2),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'GÖBEK KORDONU SARKMASI (ACİL KORD BASISI)',
            style: TextStyle(
              color: Colors.pinkAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. POZİSYON: Anneye DİZ-GÖĞÜS (secde) veya Trendelenburg pozisyonu verin (bebeğin kordona basısını azaltır).\n'
            '2. MANUEL ELEVASYON: Steril eldivenli elinizi vajinaya sokarak bebeğin başını kordonun üzerinden yukarı doğru itin. Bu eli SEZARYENE KADAR ASLA ÇIKARMAYIN!\n'
            '3. Kordonu içeri itmeye çalışmayın; dıştaki kısmı ılık SF ile ıslatılmış steril gazlı bezle sarın.\n'
            '4. Sezaryen yapılabilecek en yakın kadın doğum merkezine sirenle nakledin.',
            style: TextStyle(color: Colors.white, fontSize: 13.5, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _buildMakatEkstremiteTedavi() {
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
            'MAKAT VE EKSTREMİTE GELİŞ YÖNETİMİ',
            style: TextStyle(
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
              fontSize: 14.5,
            ),
          ),
          Divider(color: Colors.white24, height: 16),
          Text(
            '1. EKSTREMİTE GELİŞ (Tek Kol veya Tek Bacak):\n'
            '   • Sahada normal doğum imkansızdır. Bebeği ÇEKMEYİN!\n'
            '   • Anneyi diz-göğüs pozisyonuna alın, ıkınmayı engelleyin ve acil sezaryen için nakledin.\n\n'
            '2. MAKAT GELİŞ (Popo / Çift Ayak Doğuyorsa):\n'
            '   • Bebeği kesinlikle zorla çekmeyin; gövdenin kendi ağırlığıyla sarkmasına izin verin.\n'
            '   • Baş takılırsa (Mauriceau Manevrası): Parmaklarınızı bebeğin ağzına koyarak çeneyi göğse fleksiyona getirin ve başı doğurtun.\n'
            '   • Baş doğmazsa parmaklarınızla vajina duvarını iterek bebeğin burnu önünde HAVA YOLU AÇIKLIĞI sağlayın!',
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

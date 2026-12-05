import 'package:flutter/material.dart';

class IlacBilgisi {
  final String ad;
  final String kategori;
  final String form;
  final String yetiskinDozu;
  final String cocukDozu;
  final String sulandirma;
  final String uygulama;
  final String kritikNot;
  final Color temaRengi;

  IlacBilgisi({
    required this.ad,
    required this.kategori,
    required this.form,
    required this.yetiskinDozu,
    required this.cocukDozu,
    required this.sulandirma,
    required this.uygulama,
    required this.kritikNot,
    required this.temaRengi,
  });
}

class IlaclarSayfasi extends StatefulWidget {
  const IlaclarSayfasi({super.key});

  @override
  State<IlaclarSayfasi> createState() => _IlaclarSayfasiState();
}

class _IlaclarSayfasiState extends State<IlaclarSayfasi> {
  String _aramaMetni = '';
  String _seciliKategori = 'Tümü';

  final List<String> _kategoriler = [
    'Tümü',
    'Resüsitasyon & Şok',
    'Solunum & Alerji',
    'Kardiyovasküler',
    'Nöroloji & Analjezi',
    'Antidot & Toksikoloji',
    'Sıvı & Obstetrik',
  ];

  final List<IlacBilgisi> _tumIlaclar = [
    // ------------------ RESÜSİTASYON & ŞOK ------------------
    IlacBilgisi(
      ad: 'Adrenalin (Epinefrin)',
      kategori: 'Resüsitasyon & Şok',
      form: '1 mg / 1 mL ampul (1:1000)',
      yetiskinDozu:
          '• Kardiyak Arrest: 1 mg IV/IO (3-5 dk arayla).\n'
          '• Anafilaksi: 0.5 mg IM (Uyluk ön-yan).\n'
          '• Bradikardi/Şok İnfüzyonu: 2 - 10 mcg/dk IV.',
      cocukDozu:
          '• Arrest: 0.01 mg/kg (0.1 mL/kg 1:10.000) IV/IO.\n'
          '• Anafilaksi: 0.01 mg/kg (Maks: 0.3 mg) IM (1:1000).\n'
          '• Krup (İnhaler): 0.5 mL/kg (Maks: 5 mL/5 mg) nebül.',
      sulandirma:
          '• 1:10.000 Hazırlama (Pediatrik Arrest): 1 ampul Adrenalin (1 mL) + 9 mL SF = 10 mL solüsyon (1 mL = 0.1 mg / 100 mcg).\n'
          '• İnfüzyon: 1 mg Adrenalin + 100 mL SF (1 damla/dk = 0.16 mcg/dk).',
      uygulama:
          '• IV arrestte hızlı puşe yapılır ve ardından 20 mL SF ile yıkanıp kol 10-20 sn kaldırılır.\n'
          '• Anafilakside KESİNLİKLE IM uygulanır (IV bolus ölümcül aritmi yapabilir!).',
      kritikNot: 'Işıktan korunmalıdır. Alkalilerle (Sodyum Bikarbonat) aynı damar yolundan verilmez (çöker/inaktive olur).',
      temaRengi: const Color(0xFFDC2626),
    ),
    IlacBilgisi(
      ad: 'Dopamin',
      kategori: 'Resüsitasyon & Şok',
      form: '200 mg / 5 mL ampul',
      yetiskinDozu:
          '• Kardiyojenik Şok / Bradikardi: 5 - 20 mcg/kg/dk IV infüzyon.\n'
          '  -> 2-5 mcg (Renal/Dopaminerjik)\n'
          '  -> 5-10 mcg (Kardiyak/Beta 1)\n'
          '  -> 10-20 mcg (Vazopressör/Alfa)',
      cocukDozu:
          '• 5 - 20 mcg/kg/dk IV infüzyon (Yetişkinle aynı hız hedefleri).',
      sulandirma:
          '• 1 ampul (200 mg) + 500 mL SF veya %5 Dekstroz içine eklenir.\n'
          '• Konsantrasyon = 400 mcg / 1 mL olur.',
      uygulama: 'Sadece infüzyon pompası veya damla sayıcı (makro/mikro set) ile çok kontrollü IV verilir. Asla puşe yapılmaz!',
      kritikNot: 'Hipovolemik şokta sıvı açığı kapatılmadan KESİNLİKLE başlanmaz. Taşikardi ve aritmi riskini artırır.',
      temaRengi: const Color(0xFFE11D48),
    ),
    IlacBilgisi(
      ad: 'Noradrenalin (Norepinefrin)',
      kategori: 'Resüsitasyon & Şok',
      form: '4 mg / 4 mL ampul',
      yetiskinDozu: '• Şiddetli Şok / Vazodilatasyon (Sepsis, Kardiyojenik): 0.1 - 1 mcg/kg/dk IV infüzyon. Hedef MAP ≥ 65 mmHg.',
      cocukDozu: '• 0.1 - 1 mcg/kg/dk IV infüzyon.',
      sulandirma:
          '• 1 ampul (4 mg) + 100 mL %5 Dekstroz veya SF içine eklenir.\n'
          '• Konsantrasyon = 40 mcg / 1 mL olur.',
      uygulama: 'Sadece santral venden veya çok geniş periferik damardan infüzyon pompası ile verilir.',
      kritikNot: 'Dokuda ekstravaze olursa (damar dışına çıkarsa) şiddetli nekroz yapar. İğne yeri sürekli kontrol edilmelidir.',
      temaRengi: const Color(0xFFBE123C),
    ),
    IlacBilgisi(
      ad: 'Amiodaron (Cordarone)',
      kategori: 'Resüsitasyon & Şok',
      form: '150 mg / 3 mL ampul',
      yetiskinDozu:
          '• Arrest (VF/nVT 3. şok sonrası): 300 mg IV puşe.\n'
          '• Dirençli VF (5. şok sonrası): 150 mg ek IV puşe.\n'
          '• Nabızlı Stabil VT: 150 mg IV (100 mL %5 Dekstroz içinde 10-20 dakikada).',
      cocukDozu:
          '• Arrest: 5 mg/kg IV/IO bolus (3. şok sonrası).\n'
          '• Dirençli olguda 5 mg/kg tekrarlanabilir (Maks: 15 mg/kg veya 300 mg).',
      sulandirma:
          '• SADECE %5 DEKSTROZ İLE SULANDIRILIR! Serum Fizyolojik (%0.9 NaCl) içinde çöker.\n'
          '• Arrest dışı ritimlerde 150 mg + 100 mL %5 Deks içine konur.',
      uygulama: 'Kardiyak arrestte sulandırılmadan 300 mg IV hızlı verilir. Nabızlı hastada hızlı verilirse derin hipotansiyon yapar.',
      kritikNot:
          'Ciddi bradikardi ve hipotansiyon yapabilir. QTc süresini uzatır.',
      temaRengi: const Color(0xFF2563EB),
    ),
    IlacBilgisi(
      ad: 'Lidokain (Aritmal)',
      kategori: 'Resüsitasyon & Şok',
      form: '%2 (100 mg / 5 mL) veya %10 (500 mg / 5 mL)',
      yetiskinDozu:
          '• Arrest (Amiodaron yoksa VF/nVT): 1 - 1.5 mg/kg IV puşe.\n'
          '• Refrakter VF: 5-10 dk sonra 0.5 - 0.75 mg/kg ek doz (Maks: 3 mg/kg).',
      cocukDozu: '• 1 mg/kg IV/IO hızlı puşe.',
      sulandirma: '%2\'lik Lidokain 1 mL\'de 20 mg etken madde içerir. Seyreltilmeden hesaplanarak verilebilir.',
      uygulama: 'IV/IO hızlı puşe. Gerekirse endotrakeal tüp içinden verilebilir (IV dozun 2-2.5 katı).',
      kritikNot:
          'Yüksek dozda nörolojik toksisite (kasılma, nöbet, uyuşma) yapar.',
      temaRengi: const Color(0xFF0284C7),
    ),

    // ------------------ KARDİYOVASKÜLER ------------------
    IlacBilgisi(
      ad: 'Atropin Sülfat',
      kategori: 'Kardiyovasküler',
      form: '0.5 mg / 1 mL veya 1 mg / 1 mL ampul',
      yetiskinDozu:
          '• Semptomatik Bradikardi: 1 mg IV puşe (3-5 dk arayla, Maks: 3 mg).\n'
          '• Organofosfat Zehirlenmesi: 2 - 5 mg IV (sekresyonlar kuruyana kadar katlanarak).',
      cocukDozu:
          '• Bradikardi: 0.02 mg/kg IV/IO (Tek doz min: 0.1 mg, Tek doz maks: 0.5 mg).\n'
          '• Organofosfat: 0.05 mg/kg IV.',
      sulandirma:
          '• Yetişkinde sulandırmaya gerek yoktur.\n'
          '• Çocukta hassas doz için: 1 ampul (0.5 mg) + 4 mL SF = 5 mL (1 mL = 0.1 mg).',
      uygulama: 'Hızlı IV puşe yapılır. 0.5 mg altındaki yetişkin dozları paradoksal bradikardiye neden olur!',
      kritikNot: 'Mobitz Tip II ve 3. Derece AV Bloklarda genellikle etkisizdir (doğrudan Pacing gerekir).',
      temaRengi: const Color(0xFF0D9488),
    ),
    IlacBilgisi(
      ad: 'Adenozin',
      kategori: 'Kardiyovasküler',
      form: '6 mg / 2 mL flakon (3 mg/mL)',
      yetiskinDozu:
          '• Stabil SVT: İlk doz 6 mg IV hızlı bolus.\n'
          '• Yanıt yoksa (1-2 dk sonra): 12 mg IV hızlı bolus.\n',
      cocukDozu: '• İlk doz: 0.1 mg/kg IV hızlı puşe (Maks: 6 mg).\n• İkinci doz: 0.2 mg/kg IV hızlı puşe (Maks: 12 mg).',
      sulandirma: 'Sulandırılmaz. Olduğu gibi çekilir.',
      uygulama: 'Yarı ömrü 5-10 SANİYEDİR! 3 yollu musluk kullanarak 1-2 saniyede jet hızında puşe edilir. Arkasından 20 mL SF jet puşe yapılıp kol kaldırılır.',
      kritikNot: 'Astımlı ve KOAH\'lı hastalarda bronkospazmı tetikler (Kontrendikedir). Hastaya geçici asistoli/fenalık hissi vereceği söylenmelidir.',
      temaRengi: const Color(0xFF7C3AED),
    ),
    IlacBilgisi(
      ad: 'Furosemid (Lasix)',
      kategori: 'Kardiyovasküler',
      form: '20 mg / 2 mL ampul',
      yetiskinDozu:
          '• Akut Akciğer Ödemi: 40 mg IV yavaş puşe.\n'
          '• Önceden kullanıyorsa: Günlük tek dozunun 2 katı (en fazla 80 mg IV).',
      cocukDozu: '• 1 mg/kg IV yavaş puşe (Maks: 20 mg).',
      sulandirma: 'Sulandırılmaz.',
      uygulama: 'IV yavaş puşe (dakikada 20 mg aşmayacak şekilde, 1-2 dakikada verilir).',
      kritikNot: 'SKB < 90-100 mmHg ise KONTRENDİKEDİR! Hipotansiyonu ve kardiyojenik şoku derinleştirir.',
      temaRengi: const Color(0xFF1D4ED8),
    ),
    IlacBilgisi(
      ad: 'Nitrogliserin (Nitrat)',
      kategori: 'Kardiyovasküler',
      form: 'Dil Altı Tablet (5 mg) veya Sprey (0.4 mg/puf)',
      yetiskinDozu:
          '• AKS / Akut Akciğer Ödemi: 5 mg SL tablet veya 1 puf sprey.\n'
          '• 5 dakika arayla tansiyon kontrolüyle en fazla 3 kez tekrarlanır.',
      cocukDozu: 'Pediatride hastane öncesinde kullanılmaz.',
      sulandirma: 'Dil altına konur, çiğnenmeden erimesi beklenir.',
      uygulama: 'Hasta oturur veya yatar pozisyonda olmalıdır (ani senkop yapabilir).',
      kritikNot: 'KONTRENDİKASYONLAR: SKB < 90-100 mmHg, Kalp hızı < 50 veya > 100/dk, Sağ Ventrikül MI, Son 24-48 saatte Viagra/Cialis kullanımı!',
      temaRengi: const Color(0xFFDC2626),
    ),
    IlacBilgisi(
      ad: 'Asetilsalisilik Asit (Aspirin)',
      kategori: 'Kardiyovasküler',
      form: '100 mg, 300 mg veya 500 mg tablet',
      yetiskinDozu: '• Akut Koroner Sendrom (AKS): 300 mg tek doz.',
      cocukDozu: 'Çocuklarda Reye Sendromu riski nedeniyle KONTRENDİKEDİR.',
      sulandirma: 'Sulandırılmaz.',
      uygulama: 'Hemen ve tamamen ÇİĞNETİLİR (Yutulmaz, çiğnenerek mukozadan emilimi hızlandırılır).',
      kritikNot: 'Aktif mide kanaması ve aspirine bilinen alerjisi olanlarda verilmez.',
      temaRengi: const Color(0xFFDB2777),
    ),
    IlacBilgisi(
      ad: 'Magnezyum Sülfat (%15)',
      kategori: 'Kardiyovasküler',
      form: '1.5 g / 10 mL ampul (%15 solüsyon)',
      yetiskinDozu:
          '• Eklampsi (Nöbet): 4 - 6 g IV infüzyon (15-20 dakikada).\n'
          '• Torsades de Pointes (Polimorfik VT): 2 g IV (1-2 dakikada bolus).\n'
          '• Ağır Dirençli Astım: 2 g IV (100 mL SF içinde 20 dakikada).',
      cocukDozu: '• Şiddetli Astım: 40 - 50 mg/kg (Maks: 2 g) 100 mL SF içinde 20 dakikada IV infüzyon.',
      sulandirma: '2 g için: Yaklaşık 13 mL %15\'lik Magnezyum çekilip 100 mL SF torbasına eklenir. Eklampside 4 g için 27 mL konur.',
      uygulama: 'Hızlı verilirse derin hipotansiyon ve bradikardi yapar. En az 15-20 dakikada infüzyonla verilir.',
      kritikNot: 'Solunum < 12/dk olursa veya derin tendon refleksi kaybolursa Magnezyum kesilir. ANTİDOT: Kalsiyum Glukonat.',
      temaRengi: const Color(0xFF9333EA),
    ),

    // ------------------ NÖROLOJİ & ANALJEZİ ------------------
    IlacBilgisi(
      ad: 'Diazepam (Diazem)',
      kategori: 'Nöroloji & Analjezi',
      form: '10 mg / 2 mL ampul',
      yetiskinDozu:
          '• Nöbet / Status: 5 - 10 mg IV yavaş puşe (2-5 mg/dk).\n'
          '• Gerekirse 5-10 dk sonra 5 mg tekrarlanır.',
      cocukDozu:
          '• IV: 0.2 - 0.3 mg/kg IV yavaş (Maks: 5 mg).\n'
          '• Rektal: 0.5 mg/kg rektal tüp.',
      sulandirma: 'SF veya Dekstroz ile sulandırıldığında BULANIKLAŞIR VE ÇÖKER! Sulandırılmadan saf halde veya geniş damardan yavaş verilir.',
      uygulama: 'Dakikada 2 mg hızını aşmayacak şekilde çok yavaş IV verilir. IM emilimi düzensiz ve ağrılıdır.',
      kritikNot: 'Solunum depresyonu yapabilir. BVM hazır olmalıdır. ANTİDOT: Flumazenil.',
      temaRengi: const Color(0xFF4F46E5),
    ),
    IlacBilgisi(
      ad: 'Midazolam (Dormicum)',
      kategori: 'Nöroloji & Analjezi',
      form: '5 mg / 5 mL, 5 mg / 1 mL veya 15 mg / 3 mL',
      yetiskinDozu:
          '• Nöbet / Ajitasyon: 2.5 - 5 mg IV yavaş veya 5 - 10 mg IM.\n'
          '• Kardiyoversiyon Öncesi Sedasyon: 2.5 mg IV.',
      cocukDozu:
          '• Nöbet (IV): 0.1 - 0.2 mg/kg IV.\n'
          '• Damar Yolu Yoksa (Bukkal/Nazal): 0.2 mg/kg (Maks: 5 mg).\n'
          '• IM: 0.15 mg/kg IM.',
      sulandirma: '5 mg / 1 mL ampul ise 4 mL SF eklenerek 5 mL\'ye (1 mL = 1 mg) seyreltilmesi doz kontrolünü kolaylaştırır.',
      uygulama: 'IV yavaş puşe (2 dakikada), IM veya mukozal atomizör ile burun/yanak içine sıkılarak verilir.',
      kritikNot:
          'Diazepamdan daha güçlü solunum depresyonu yapar. Kısa etkilidir.',
      temaRengi: const Color(0xFF6366F1),
    ),
    IlacBilgisi(
      ad: 'Fentanil',
      kategori: 'Nöroloji & Analjezi',
      form: '100 mcg / 2 mL ampul (50 mcg/mL)',
      yetiskinDozu: '• Şiddetli Travma / Yanık Ağrısı: 1 mcg/kg (50 - 100 mcg) IV yavaş puşe.',
      cocukDozu: '• 1 mcg/kg IV yavaş veya İntranazal.',
      sulandirma: '1 ampul (2 mL / 100 mcg) + 8 mL SF = 10 mL (1 mL = 10 mcg) haline getirilirse titre etmesi çok güvenlidir.',
      uygulama: '1-2 dakikada yavaş IV veya nazal sprey ucuyla uygulanır.',
      kritikNot: 'Hızlı IV verilirse GÖĞÜS KAFESİ RİJİDİTESİNE (tahta göğüs) yol açarak solunumu durdurabilir! ANTİDOT: Nalokson.',
      temaRengi: const Color(0xFF0284C7),
    ),
    IlacBilgisi(
      ad: 'Parasetamol (Perfalgan)',
      kategori: 'Nöroloji & Analjezi',
      form: '1 g / 100 mL IV Flakon (10 mg / 1 mL)',
      yetiskinDozu: '• Hafif-Orta Ağrı / Ateş: 1 gram (100 mL) IV infüzyon.',
      cocukDozu: '• 10 - 15 mg/kg IV infüzyon (4-6 saatte bir).',
      sulandirma: 'Kendisi 100 mL solüsyon halindedir, direkt verilir. Çocuklar için içinden kg hesabı çekilir.',
      uygulama: '15-20 dakikada IV infüzyon.',
      kritikNot: 'Ciddi karaciğer yetmezliğinde kontrendikedir.',
      temaRengi: const Color(0xFF0D9488),
    ),
    IlacBilgisi(
      ad: 'Haloperidol (Norodol)',
      kategori: 'Nöroloji & Analjezi',
      form: '5 mg / 1 mL ampul',
      yetiskinDozu: '• Şiddetli Ajitasyon / Psikoz: 2.5 - 5 mg IM.',
      cocukDozu: 'Acil sahada çocuklarda rutin önerilmez.',
      sulandirma: 'Sulandırılmaz.',
      uygulama: 'Sahada IM (İntramüsküler) tercih edilir.',
      kritikNot:
          'QT uzaması ve ekstrapiramidal yan etkiler (kasılmalar) yapabilir.',
      temaRengi: const Color(0xFF475569),
    ),

    // ------------------ SOLUNUM & ALERJİ ------------------
    IlacBilgisi(
      ad: 'Salbutamol (Ventolin)',
      kategori: 'Solunum & Alerji',
      form: 'Nebül: 2.5 mg / 2.5 mL | İnhaler: 100 mcg/puf',
      yetiskinDozu:
          '• Astım/KOAH: Nebülizatör ile 2.5 - 5 mg (1-2 nebül) 15-20 dakikada.\n'
          '• İnhaler ile 4 - 8 puf.',
      cocukDozu: '• Nebül: 0.15 mg/kg/doz (Min 2.5 mg, Maks: 5 mg).',
      sulandirma:
          'Nebülizatör haznesine sıvı az gelirse 1-2 mL SF eklenebilir.',
      uygulama: 'Nebülizatör maskesine 6 - 8 L/dk Oksijen bağlanarak buhar halinde solutulur.',
      kritikNot: 'Taşikardi ve tremor yapar. Hiperpotasemide K+ düşürmek için de yüksek doz kullanılır.',
      temaRengi: const Color(0xFF16A34A),
    ),
    IlacBilgisi(
      ad: 'İpratropium Bromür (Atrovent)',
      kategori: 'Solunum & Alerji',
      form: '250 mcg / 2 mL veya 500 mcg / 2 mL nebül',
      yetiskinDozu: '• 500 mcg nebülizatör ile Salbutamol ile kombine edilerek uygulanır.',
      cocukDozu: '• < 20 kg: 250 mcg nebül.\n• ≥ 20 kg: 500 mcg nebül.',
      sulandirma: 'Salbutamol nebülü ile doğrudan aynı nebülizatör haznesine dökülebilir.',
      uygulama: '6 - 8 L/dk Oksijen akımı ile buharlaştırılır. Göze gelmemesine dikkat edilir.',
      kritikNot:
          'Glokomlu hastalarda maskenin göze buhar vermemesi sağlanmalıdır.',
      temaRengi: const Color(0xFF15803D),
    ),
    IlacBilgisi(
      ad: 'Metilprednizolon (Prednol)',
      kategori: 'Solunum & Alerji',
      form: '20 mg, 40 mg, 250 mg flakon (Toz + Çözücü)',
      yetiskinDozu:
          '• Astım/KOAH: 1 - 2 mg/kg (ortalama 40 - 80 mg) IV puşe.\n'
          '• Anafilaksi: 1 - 2 mg/kg (Maks: 120 mg) IV.',
      cocukDozu: '• 1 - 2 mg/kg IV puşe (Maksimum 60 mg/gün).',
      sulandirma: 'Kendi içerisindeki 2 mL\'lik steril çözücüsü ile toz tamamen berraklaşana kadar çalkalanır.',
      uygulama: 'IV yavaş puşe (1-2 dakikada) veya IM uygulanabilir.',
      kritikNot: 'Etkisi 1-2 saat sonra başlar; akut anafilakside Adrenalinin yerini tutmaz.',
      temaRengi: const Color(0xFF166534),
    ),
    IlacBilgisi(
      ad: 'Deksametazon (Dekort)',
      kategori: 'Solunum & Alerji',
      form: '8 mg / 2 mL ampul (4 mg/mL)',
      yetiskinDozu: '• Kafa İçi Basınç (KİBAS): 8 - 16 mg IV.\n• Şiddetli Alerji: 8 mg IV/IM.',
      cocukDozu:
          '• Krup Sendromu: 0.15 - 0.6 mg/kg tek doz oral/IV/IM (Maks: 16 mg).',
      sulandirma: 'Sulandırılmadan doğrudan çekilip verilebilir.',
      uygulama: 'IV yavaş puşe veya IM. Krupta çocuk ağlamasın diye oral olarak da içirilebilir.',
      kritikNot: 'Krup tedavisinde yarı ömrü uzun (36-72 sa) olduğu için en etkili tek doz steroiddir.',
      temaRengi: const Color(0xFF0F766E),
    ),
    IlacBilgisi(
      ad: 'Feniramin (Avil)',
      kategori: 'Solunum & Alerji',
      form: '45.5 mg / 2 mL ampul',
      yetiskinDozu: '• Alerjik Reaksiyon / Anafilaksi (Adrenalin Sonrası): 1 ampul (45.5 mg) IV/IM.',
      cocukDozu: '• 1 mg/kg IV yavaş puşe veya IM.',
      sulandirma: 'Sulandırmadan veya az miktar SF ile yavaş verilir.',
      uygulama:
          'IV çok yavaş puşe (hızlı verilirse hipotansiyon yapar) veya IM.',
      kritikNot: 'Uyku hali (sedasyon) yapar.',
      temaRengi: const Color(0xFFDB2777),
    ),

    // ------------------ ANTİDOT & TOKSİKOLOJİ ------------------
    IlacBilgisi(
      ad: 'Nalokson (Narcan)',
      kategori: 'Antidot & Toksikoloji',
      form: '0.4 mg / 1 mL ampul',
      yetiskinDozu:
          '• Opioid Doz Aşımı: 0.4 - 2 mg IV/IM/SC/IO/İntranazal.\n'
          '• Apne/Koma: 2 mg IV başlangıç dozu verilebilir.\n'
          '• Düzelme olmazsa 2-3 dk arayla tekrarlanır (Maks: 10 mg).',
      cocukDozu: '• 0.1 mg/kg IV/IO/IM/İntranazal (Maksimum tek doz: 2 mg).',
      sulandirma: 'Bağımlı hastada yoksunluk krizini önlemek için 0.4 mg + 9 mL SF (1 mL = 0.04 mg) yapılıp solunum gelene kadar titre edilir.',
      uygulama: 'IV, IM, IO, SC veya atomizör ile nazal.',
      kritikNot: 'Yarı ömrü opioidden kısadır! Hasta uyanıp iyileşse bile 30 dk sonra tekrar komaya girebilir; asla sahada bırakılmaz.',
      temaRengi: const Color(0xFFEA580C),
    ),
    IlacBilgisi(
      ad: 'Sodyum Bikarbonat (%8.4 NaHCO3)',
      kategori: 'Antidot & Toksikoloji',
      form: '%8.4 ampul (1 mL = 1 mEq Na+ ve 1 mEq HCO3-)',
      yetiskinDozu:
          '• TCA Zehirlenmesi (QRS > 0.12 sn): 1 - 2 mEq/kg (50-100 mEq) IV puşe.\n'
          '• Crush Sendromu / Ağır Asidoz: 50 mEq IV infüzyon.',
      cocukDozu: '• 1 mEq/kg IV yavaş puşe (Bebeklerde %4.2\'ye seyreltilerek verilir).',
      sulandirma: 'Yetişkinde saf verilir. Bebeklerde 1:1 SF ile sulandırılarak hiperozmolarite önlenir.',
      uygulama: '2-3 dakikada yavaş IV verilir. Kalsiyum Glukonat veya Adrenalin ile aynı damar yolundan verilmez (ÇÖKER!).',
      kritikNot: 'TCA zehirlenmesinde sodyum yükü sağlayarak ölümcül ritim bozukluğunu hızla çevirir.',
      temaRengi: const Color(0xFFE11D48),
    ),
    IlacBilgisi(
      ad: 'Kalsiyum Glukonat (%10)',
      kategori: 'Antidot & Toksikoloji',
      form: '10 mL ampul (%10 solüsyon)',
      yetiskinDozu:
          '• Hiperpotasemi (Crush): 10 - 20 mL IV yavaş.\n'
          '• Kalsiyum Kanal Blokörü Zehirlenmesi: 10 - 20 mL IV.\n'
          '• Magnezyum Toksisitesi Antidotu: 10 mL IV.',
      cocukDozu:
          '• 0.5 mL/kg (%10 Kalsiyum Glukonat) IV yavaş puşe (Maks: 10 mL).',
      sulandirma:
          'Mümkünse 50-100 mL SF veya D5W içine konarak infüzyonla verilir.',
      uygulama: 'Çok yavaş (5-10 dakikada) IV puşe yapılır. Hızlı verilirse kardiyak arrest ve ciddi doku nekrozu yapar.',
      kritikNot: 'Sodyum Bikarbonat ile aynı setten verilmez! Dijital (Digoksin) zehirlenmesinde KONTRENDİKEDİR.',
      temaRengi: const Color(0xFF0891B2),
    ),
    IlacBilgisi(
      ad: 'Aktif Kömür',
      kategori: 'Antidot & Toksikoloji',
      form: '50 g toz şişe',
      yetiskinDozu: '• Oral alımdan sonraki ilk 1 saat içinde 50 g tek doz.',
      cocukDozu: '• 1 g/kg oral.',
      sulandirma: 'Şişe içerisine 200-300 mL su eklenip kapağı kapatılarak iyice çalkalanır ve süspansiyon yapılır.',
      uygulama: 'Ağızdan içirilir veya NG tüpten verilir.',
      kritikNot: 'Bilinç kapalıysa ve solunum güvencede değilse KESİNLİKLE VERİLMEZ. Asit, kostik, demir, lityum ve alkolde etkisizdir.',
      temaRengi: const Color(0xFF64748B),
    ),
    IlacBilgisi(
      ad: 'Flumazenil (Anexate)',
      kategori: 'Antidot & Toksikoloji',
      form: '0.5 mg / 5 mL ampul',
      yetiskinDozu: '• Benzodiazepin (Diazepam/Midazolam) Zehirlenmesi: 0.2 mg IV (30 saniyede).',
      cocukDozu: '• 0.01 mg/kg IV (Maksimum 0.2 mg).',
      sulandirma: 'Saf verilebilir.',
      uygulama: 'IV yavaş (30 saniyede). Yanıt yoksa 0.3 mg eklenir.',
      kritikNot: 'Epilepsi hastalarında veya TCA ile birlikte alımlarda verilirse DURDURULAMAYAN NÖBET (Status) tetikler!',
      temaRengi: const Color(0xFF78350F),
    ),

    // ------------------ SIVI & OBSTETRİK ------------------
    IlacBilgisi(
      ad: 'Dekstroz (%10 ve %20)',
      kategori: 'Sıvı & Obstetrik',
      form: 'IV Solüsyon / Ampul',
      yetiskinDozu:
          '• Hipoglisemi (KŞ < 60): %20 Dekstrozdan 100 - 150 mL hızlı IV.',
      cocukDozu: '• Hipoglisemi: %10 Dekstrozdan 2 - 5 mL/kg IV yavaş.',
      sulandirma: '%20 Dekstroz, yarı yarıya SF veya distile su ile sulandırılarak %10 elde edilebilir.',
      uygulama: 'Damar yolunun sağlam olduğundan emin olun (Cilt altına kaçarsa ağır nekroz yapar).',
      kritikNot: 'İnmeli ve iskemik hastalarda hipoglisemi yoksa KESİNLİKLE dekstrozlu sıvı verilmez.',
      temaRengi: const Color(0xFFD97706),
    ),
    IlacBilgisi(
      ad: 'Glukagon',
      kategori: 'Sıvı & Obstetrik',
      form: '1 mg Flakon (Toz + Çözücü)',
      yetiskinDozu:
          '• Damar Yolu Açılamayan Hipoglisemi: 1 mg IM/SC.\n'
          '• Beta Blokör / Kalsiyum Kanal Blokörü Zehirlenmesi: 3 - 10 mg IV (SKKM kararıyla).',
      cocukDozu: '• < 20 kg: 0.5 mg IM/SC.\n• ≥ 20 kg: 1 mg IM/SC.',
      sulandirma: 'Kendi çözücüsü ile sulandırılır.',
      uygulama: 'IM veya SC. Beta-blokör zehirlenmesinde IV verilir.',
      kritikNot: 'Açlık, kaşeksi veya kronik alkolizm durumlarında glikojen depoları boş olduğu için işe yaramaz.',
      temaRengi: const Color(0xFFEA580C),
    ),
    IlacBilgisi(
      ad: 'Oksitosin (Synpacton)',
      kategori: 'Sıvı & Obstetrik',
      form: '5 IU / 1 mL ampul',
      yetiskinDozu: '• Postpartum Kanama / Uterus Atonisi: 10 - 20 IU, 500 mL SF içine infüzyon veya 10 IU IM.',
      cocukDozu: 'Kullanılmaz.',
      sulandirma: '500 mL %0.9 NaCl içine 2-4 ampul eklenir.',
      uygulama: 'Hızlı IV bolus YAPILMAZ (derin hipotansiyon yapar). Kontrollü IV infüzyon veya uyluktan IM verilir.',
      kritikNot: 'Bebek ve plasenta TAMAMEN doğmadan önce uygulanmaz.',
      temaRengi: const Color(0xFFBE185D),
    ),
    IlacBilgisi(
      ad: 'Traneksamik Asit (TXA / Transamine)',
      kategori: 'Sıvı & Obstetrik',
      form: '250 mg / 5 mL ampul',
      yetiskinDozu: '• Masif Kanamalı Travma / Hemorajik Şok: 1 gram (4 ampul) IV infüzyon.',
      cocukDozu: '• Masif Kanama: 15 mg/kg IV (Maks: 1 g).',
      sulandirma: '1 gram TXA, 100 mL %0.9 NaCl içine katılır.',
      uygulama: '10 dakikada yavaş IV infüzyonla verilir. Hızlı verilirse hipotansiyon yapar.',
      kritikNot:
          'Travmanın veya kanamanın başladığı ilk 3 SAAT İÇİNDE verilmelidir.',
      temaRengi: const Color(0xFFC2410C),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtrelenmisListe = _tumIlaclar.where((ilac) {
      final kategoriUyumu =
          _seciliKategori == 'Tümü' || ilac.kategori == _seciliKategori;
      final aranan = _aramaMetni.toLowerCase();
      final aramaUyumu =
          ilac.ad.toLowerCase().contains(aranan) ||
          ilac.kategori.toLowerCase().contains(aranan) ||
          ilac.yetiskinDozu.toLowerCase().contains(aranan);
      return kategoriUyumu && aramaUyumu;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          'Acil İlaçlar & Doz Rehberi',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Kategori Çipleri
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              color: const Color(0xFF1E293B),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _kategoriler.map((kat) {
                    final bool secili = _seciliKategori == kat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 6.0),
                      child: ChoiceChip(
                        label: Text(
                          kat,
                          style: TextStyle(
                            color: secili ? Colors.black : Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.5,
                          ),
                        ),
                        selected: secili,
                        selectedColor: Colors.white,
                        backgroundColor: const Color(0xFF334155),
                        onSelected: (_) =>
                            setState(() => _seciliKategori = kat),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // İlaç Kartları Listesi
            Expanded(
              child: filtrelenmisListe.isEmpty
                  ? const Center(
                      child: Text(
                        'Aradığınız kriterde ilaç bulunamadı.',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                      itemCount: filtrelenmisListe.length,
                      itemBuilder: (context, index) =>
                          _AcilirIlacKarti(ilac: filtrelenmisListe[index]),
                    ),
            ),

            // Alt Arama Çubuğu
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFF1E293B),
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black54,
                    blurRadius: 10,
                    offset: Offset(0, -3),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
              child: TextField(
                onChanged: (val) => setState(() => _aramaMetni = val),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                decoration: InputDecoration(
                  hintText: 'İlaç adı, etken madde veya endikasyon ara...',
                  hintStyle: const TextStyle(
                    color: Colors.white60,
                    fontSize: 13,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Colors.greenAccent,
                    size: 22,
                  ),
                  suffixIcon: _aramaMetni.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: Colors.white70,
                            size: 18,
                          ),
                          onPressed: () => setState(() => _aramaMetni = ''),
                        )
                      : null,
                  filled: true,
                  fillColor: const Color(0xFF334155),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================================
// KAPALIYKEN GRİ (#334155), TIKLANIP AÇILINCA BEYAZ (#FFFFFF) OLAN İLAÇ KARTI
// =========================================================================
class _AcilirIlacKarti extends StatefulWidget {
  final IlacBilgisi ilac;
  const _AcilirIlacKarti({required this.ilac});

  @override
  State<_AcilirIlacKarti> createState() => _AcilirIlacKartiState();
}

class _AcilirIlacKartiState extends State<_AcilirIlacKarti> {
  bool _acikMi = false;

  @override
  Widget build(BuildContext context) {
    final ilac = widget.ilac;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        // Kapalıyken Gri (#334155), Açılınca Beyaz (#FFFFFF)
        color: _acikMi ? Colors.white : const Color(0xFF334155),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: _acikMi ? ilac.temaRengi : Colors.white24,
          width: _acikMi ? 2.2 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: _acikMi
                ? ilac.temaRengi.withValues(alpha: 0.25)
                : Colors.black38,
            blurRadius: _acikMi ? 12 : 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          onExpansionChanged: (acildi) {
            setState(() => _acikMi = acildi);
          },
          iconColor: ilac.temaRengi,
          collapsedIconColor: Colors.white70,
          leading: CircleAvatar(
            backgroundColor: _acikMi
                ? ilac.temaRengi.withValues(alpha: 0.15)
                : Colors.white.withValues(alpha: 0.12),
            child: Icon(
              Icons.medication,
              color: _acikMi ? ilac.temaRengi : Colors.white,
              size: 24,
            ),
          ),
          title: Text(
            ilac.ad,
            style: TextStyle(
              // Kapalıyken Beyaz Yazı, Açılınca Koyu Siyah/Lacivert Yazı
              color: _acikMi ? const Color(0xFF0F172A) : Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 16,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3.0),
            child: Text(
              ilac.form,
              style: TextStyle(
                color: _acikMi ? ilac.temaRengi : Colors.white70,
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          children: [
            const Divider(color: Color(0xFFCBD5E1), thickness: 1, height: 14),

            // 1. Yetişkin Dozu
            _buildDozKutusu(
              baslik: 'YETİŞKİN DOZU',
              metin: ilac.yetiskinDozu,
              arkaPlanRengi: const Color(0xFFEFF6FF),
              kenarlikRengi: const Color(0xFF1D4ED8),
              ikon: Icons.person,
            ),
            const SizedBox(height: 8),

            // 2. Çocuk Dozu
            _buildDozKutusu(
              baslik: 'ÇOCUK DOZU',
              metin: ilac.cocukDozu,
              arkaPlanRengi: const Color(0xFFFDF2F8),
              kenarlikRengi: const Color(0xFFBE185D),
              ikon: Icons.child_care,
            ),
            const SizedBox(height: 8),

            // 3. Nasıl Sulandırılır?
            _buildDozKutusu(
              baslik: 'NASIL SULANDIRILIR?',
              metin: ilac.sulandirma,
              arkaPlanRengi: const Color(0xFFF0FDFA),
              kenarlikRengi: const Color(0xFF0F766E),
              ikon: Icons.science,
            ),
            const SizedBox(height: 8),

            // 4. Uygulama Yolu & Hızı
            _buildDozKutusu(
              baslik: 'UYGULAMA YOLU & HIZI',
              metin: ilac.uygulama,
              arkaPlanRengi: const Color(0xFFFFFBEB),
              kenarlikRengi: const Color(0xFFB45309),
              ikon: Icons.speed,
            ),
            const SizedBox(height: 8),

            // 5. Kritik Uyarı
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFDC2626), width: 1.5),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: Color(0xFFDC2626),
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      ilac.kritikNot,
                      style: const TextStyle(
                        color: Color(0xFF991B1B),
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDozKutusu({
    required String baslik,
    required String metin,
    required Color arkaPlanRengi,
    required Color kenarlikRengi,
    required IconData ikon,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: arkaPlanRengi,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: kenarlikRengi.withValues(alpha: 0.45),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(ikon, color: kenarlikRengi, size: 18),
              const SizedBox(width: 6),
              Text(
                baslik,
                style: TextStyle(
                  color: kenarlikRengi,
                  fontWeight: FontWeight.w800,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            metin,
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 13,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

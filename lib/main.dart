import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'splash_screen.dart';
import 'algoritmalar_sayfasi.dart';
import 'ekg/ekg_rehberi.dart';
import 'ilaclar_sayfasi.dart';
import 'ventilator_sayfasi.dart';
import 'infuzyon_sayfasi.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const AcilCantaApp());
}

class AcilCantaApp extends StatelessWidget {
  const AcilCantaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Acil Çanta',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa>
    with SingleTickerProviderStateMixin {
  bool _menuAcik = false;
  late AnimationController _animController;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    );
    _expandAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _menuAcik = !_menuAcik;
      if (_menuAcik) {
        _animController.forward();
      } else {
        _animController.reverse();
      }
    });
  }

  void _sayfayaGit(Widget hedefSayfa) {
    if (_menuAcik) _toggleMenu();
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 250),
        pageBuilder: (context, animation, secondaryAnimation) => hedefSayfa,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(0.05, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
              child: child,
            ),
          );
        },
      ),
    );
  }

  // Reklamsız / Pro Sürüm Satın Alma Penceresi
  void _proSatinAlmaPenceresiGoster(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1E293B),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 20,
              offset: Offset(0, -5),
            ),
          ],
        ),
        padding: EdgeInsets.fromLTRB(
          24,
          16,
          24,
          MediaQuery.of(context).padding.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF059669), Color(0xFF10B981)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF10B981).withValues(alpha: 0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                Icons.workspace_premium_rounded,
                color: Colors.white,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Acil Çanta Pro',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Sahada kesintisiz, tam odaklanmış ve reklamsız deneyim.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white60, fontSize: 13.5),
            ),
            const SizedBox(height: 24),
            _buildOzellikSatiri(
              ikon: Icons.block_rounded,
              renk: Colors.redAccent,
              baslik: 'Sıfır Reklam Garantisi',
              aciklama: 'Kritik vaka yönetiminde ve algoritmalarda hiçbir reklamla karşılaşmazsınız.',
            ),
            const SizedBox(height: 14),
            _buildOzellikSatiri(
              ikon: Icons.speed_rounded,
              renk: Colors.amberAccent,
              baslik: 'Işık Hızında Erişim',
              aciklama: 'İlaç dozları ve acil algoritmalara bekleme olmadan anında geçiş yapın.',
            ),
            const SizedBox(height: 14),
            _buildOzellikSatiri(
              ikon: Icons.favorite_rounded,
              renk: Colors.pinkAccent,
              baslik: 'Saha Personeline Destek',
              aciklama: 'Uygulamanın bağımsız olarak güncel ve ücretsiz kalmasına katkı sağlayın.',
            ),
            const SizedBox(height: 26),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Satın alma servisi bağlanıyor... Çok yakında aktif!',
                      ),
                      backgroundColor: Color(0xFF10B981),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag_outlined, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Reklamsız Sürüme Geç (Ömür Boyu)',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Önceki satın alımlar taranıyor...'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: const Text(
                'Daha Önce Satın Aldım (Satın Alımı Geri Yükle)',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildOzellikSatiri({
    required IconData ikon,
    required Color renk,
    required String baslik,
    required String aciklama,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: renk.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(ikon, color: renk, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                baslik,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                aciklama,
                style: const TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'İyi Nöbetler',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Acil Klinik Rehber',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => _proSatinAlmaPenceresiGoster(context),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E293B),
                              borderRadius: const BorderRadius.all(
                                Radius.circular(14),
                              ),
                              border: Border.all(
                                color: const Color(0xFF10B981)
                                    .withValues(alpha: 0.4),
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF10B981)
                                      .withValues(alpha: 0.15),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.medical_services_rounded,
                              color: Colors.greenAccent,
                              size: 26,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      8,
                      20,
                      MediaQuery.of(context).padding.bottom + 105,
                    ),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      _buildBuyukModulKarti(
                        baslik: 'Tedavi Algoritmaları',
                        altBaslik: 'Yetişkin, ÇİLYAD Pediatrik, Doğum ve Triyaj Protokolleri',
                        ikon: Icons.account_tree_rounded,
                        renk1: const Color(0xFF991B1B),
                        renk2: const Color(0xFFDC2626),
                        hedefSayfa: const AlgoritmalarSayfasi(),
                      ),
                      const SizedBox(height: 16),
                      _buildBuyukModulKarti(
                        baslik: 'Canlı EKG & Simülatör',
                        altBaslik: 'Pro Simülatör, Ritim Analizi ve STEMI Lokalizasyonları',
                        ikon: Icons.monitor_heart,
                        renk1: const Color(0xFF166534),
                        renk2: const Color(0xFF16A34A),
                        hedefSayfa: const EkgRehberiSayfasi(),
                      ),
                      const SizedBox(height: 16),
                      _buildBuyukModulKarti(
                        baslik: 'İlaçlar ve Doz Rehberi',
                        altBaslik: 'Endikasyonlar, Sulandırma, IV/IM Dozları ve Kritik Uyarılar',
                        ikon: Icons.medication_liquid,
                        renk1: const Color(0xFF1E40AF),
                        renk2: const Color(0xFF2563EB),
                        hedefSayfa: const IlaclarSayfasi(),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(16),
                          ),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.verified_user_rounded,
                              color: Colors.greenAccent,
                              size: 28,
                            ),
                            SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Çevrimdışı (Offline) Mod Aktif',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'İnternet bağlantısı gerektirmeden sahada kesintisiz çalışır.',
                                    style: TextStyle(
                                      color: Colors.white60,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // MENÜ AÇIKKEN ARKA PLAN KARARTMA (DOKUNUNCA KAPANIR)
          if (_menuAcik)
            GestureDetector(
              onTap: _toggleMenu,
              child: Container(color: Colors.black.withValues(alpha: 0.65)),
            ),

          // ALTTA TAM ORTADA BASINCA BÜYÜYEN YUVARLAK RENKLİ NAVİGASYON BUTONU
          Positioned(
            left: 0,
            right: 0,
            bottom: MediaQuery.of(context).padding.bottom + 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. ALT SEÇENEK: İNFÜZYON POMPASI SİMÜLATÖRÜ
                ScaleTransition(
                  scale: _expandAnimation,
                  alignment: Alignment.bottomCenter,
                  child: FadeTransition(
                    opacity: _expandAnimation,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildYuvarlakSecenek(
                        etiket: 'İnfüzyon Pompası',
                        ikon: Icons.water_drop_rounded,
                        renk1: const Color(0xFF7C3AED),
                        renk2: const Color(0xFF9333EA),
                        onTap: () => _sayfayaGit(const InfuzyonSayfasi()),
                      ),
                    ),
                  ),
                ),

                // 2. ALT SEÇENEK: MEKANİK VENTİLATÖR SİMÜLATÖRÜ
                ScaleTransition(
                  scale: _expandAnimation,
                  alignment: Alignment.bottomCenter,
                  child: FadeTransition(
                    opacity: _expandAnimation,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _buildYuvarlakSecenek(
                        etiket: 'Ventilatör Simülatörü',
                        ikon: Icons.air_rounded,
                        renk1: const Color(0xFF0284C7),
                        renk2: const Color(0xFF0EA5E9),
                        onTap: () => _sayfayaGit(const VentilatorSayfasi()),
                      ),
                    ),
                  ),
                ),

                // ANA YUVARLAK RENKLİ BÜYÜYEN BUTON
                GestureDetector(
                  onTap: _toggleMenu,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutBack,
                    width: _menuAcik ? 72 : 66,
                    height: _menuAcik ? 72 : 66,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: _menuAcik
                            ? [const Color(0xFFDC2626), const Color(0xFFEF4444)]
                            : [
                                const Color(0xFF059669),
                                const Color(0xFF10B981),
                              ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                              (_menuAcik
                                      ? const Color(0xFFEF4444)
                                      : const Color(0xFF10B981))
                                  .withValues(alpha: 0.45),
                          blurRadius: _menuAcik ? 18 : 12,
                          spreadRadius: _menuAcik ? 2 : 0,
                          offset: const Offset(0, 6),
                        ),
                      ],
                      border: Border.all(color: Colors.white24, width: 1.5),
                    ),
                    child: AnimatedRotation(
                      turns: _menuAcik ? 0.125 : 0.0,
                      duration: const Duration(milliseconds: 250),
                      child: Icon(
                        _menuAcik
                            ? Icons.add_rounded
                            : Icons.monitor_heart_outlined,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildYuvarlakSecenek({
    required String etiket,
    required IconData ikon,
    required Color renk1,
    required Color renk2,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 6, 18, 6),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: renk2.withValues(alpha: 0.6), width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: Colors.black54,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [renk1, renk2],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Icon(ikon, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Text(
              etiket,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBuyukModulKarti({
    required String baslik,
    required String altBaslik,
    required IconData ikon,
    required Color renk1,
    required Color renk2,
    required Widget hedefSayfa,
  }) {
    return InkWell(
      onTap: () => _sayfayaGit(hedefSayfa),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 125,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          gradient: LinearGradient(
            colors: [renk1, renk2],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: renk1.withValues(alpha: 0.45),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -15,
              bottom: -20,
              child: Icon(
                ikon,
                size: 130,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(10),
                          ),
                        ),
                        child: Icon(ikon, color: Colors.white, size: 24),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.white70,
                        size: 18,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    baslik,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18.5,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    altBaslik,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

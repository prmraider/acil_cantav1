import 'dart:async';

import 'package:flutter/material.dart';

class InfuzyonSayfasi extends StatefulWidget {
  const InfuzyonSayfasi({super.key});

  @override
  State<InfuzyonSayfasi> createState() => _InfuzyonSayfasiState();
}

class _InfuzyonSayfasiState extends State<InfuzyonSayfasi> {
  // POMPA TİPİ: true = Serum Torbası (Volümetrik), false = Enjektör (Perfüzör)
  bool _serumModu = true;

  // HACİM SEÇENEKLERİ
  int _seciliHacim =
      500; // Serum: 100, 250, 500, 1000 mL | Enjektör: 50, 20, 10 mL

  // CİHAZ AYARLARI
  double _akisHiziMlSaat = 100.0; // mL/saat (0.1 - 1200)
  double _hedefHacimVtbi = 500.0; // Verilecek Hacim (mL)
  String _seciliKutu = 'RATE'; // 'RATE' veya 'VTBI'

  // ÇALIŞMA VE ALARM DURUMLARI
  bool _calisiyor = false;
  bool _bolusAktif = false;
  bool _havaVeyaOkluzyonAlarmi = false;
  bool _alarmSusturuldu = false;

  double _gidenHacimMl = 0.0;
  Timer? _timer;
  int _animasyonAdimi = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 280), (_) {
      if (!mounted) return;
      setState(() {
        _animasyonAdimi = (_animasyonAdimi + 1) % 4;
        if (_calisiyor && !_havaVeyaOkluzyonAlarmi) {
          double aktifHiz = _bolusAktif
              ? (_serumModu ? 999.0 : 400.0)
              : _akisHiziMlSaat;
          _gidenHacimMl += (aktifHiz / 3600.0) * 0.28;

          if (_gidenHacimMl >= _hedefHacimVtbi ||
              _gidenHacimMl >= _seciliHacim) {
            _gidenHacimMl = _hedefHacimVtbi.clamp(0.0, _seciliHacim.toDouble());
            _calisiyor = false;
            _bolusAktif = false;
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  List<int> get _mevcutHacimSecenekleri =>
      _serumModu ? [100, 250, 500, 1000] : [50, 20, 10];

  double get _kalanHacimMl =>
      (_hedefHacimVtbi - _gidenHacimMl).clamp(0.0, _seciliHacim.toDouble());

  // Kalan Süre (Saat:Dakika)
  String get _kalanSureMetni {
    double aktifHiz = _bolusAktif
        ? (_serumModu ? 999.0 : 400.0)
        : _akisHiziMlSaat;
    if (aktifHiz <= 0 || _kalanHacimMl <= 0) return '00:00';
    double toplamSaat = _kalanHacimMl / aktifHiz;
    int saat = toplamSaat.floor();
    int dakika = ((toplamSaat - saat) * 60).round();
    if (dakika == 60) {
      saat += 1;
      dakika = 0;
    }
    return '${saat.toString().padLeft(2, '0')}:${dakika.toString().padLeft(2, '0')}';
  }

  // Dakikadaki damla karşılığı (Standart makro set: 20 gtt/mL)
  int get _damlaDk =>
      ((_bolusAktif ? (_serumModu ? 999.0 : 400.0) : _akisHiziMlSaat) *
              20.0 /
              60.0)
          .round();

  bool get _yakinBitisUyarisi =>
      _calisiyor &&
      _kalanHacimMl > 0 &&
      _kalanHacimMl <= (_serumModu ? 15.0 : 3.0);

  bool get _bitisAlarmi =>
      !_calisiyor && _gidenHacimMl > 0 && _kalanHacimMl <= 0.05;

  void _pompaModuDegistir(bool serumOlsunMu) {
    setState(() {
      _serumModu = serumOlsunMu;
      _calisiyor = false;
      _bolusAktif = false;
      _havaVeyaOkluzyonAlarmi = false;
      _gidenHacimMl = 0.0;
      if (_serumModu) {
        _seciliHacim = 500;
        _hedefHacimVtbi = 500.0;
        _akisHiziMlSaat = 100.0;
      } else {
        _seciliHacim = 50;
        _hedefHacimVtbi = 50.0;
        _akisHiziMlSaat = 12.0;
      }
    });
  }

  void _hacimSec(int yeniHacim) {
    setState(() {
      _seciliHacim = yeniHacim;
      _calisiyor = false;
      _bolusAktif = false;
      _havaVeyaOkluzyonAlarmi = false;
      _gidenHacimMl = 0.0;
      _hedefHacimVtbi = yeniHacim.toDouble();
    });
  }

  void _degerDegistir(double fark) {
    setState(() {
      if (_seciliKutu == 'RATE') {
        _akisHiziMlSaat = double.parse(
          (_akisHiziMlSaat + fark).clamp(0.1, 1200.0).toStringAsFixed(1),
        );
      } else {
        _hedefHacimVtbi = double.parse(
          (_hedefHacimVtbi + fark)
              .clamp(0.5, _seciliHacim.toDouble())
              .toStringAsFixed(1),
        );
      }
    });
  }

  void _sistemiSifirla() {
    setState(() {
      _calisiyor = false;
      _bolusAktif = false;
      _havaVeyaOkluzyonAlarmi = false;
      _alarmSusturuldu = false;
      _gidenHacimMl = 0.0;
      _hedefHacimVtbi = _seciliHacim.toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    Color durumRengi = Colors.white54;
    String durumMetni = 'BEKLEMEDE (STOP)';

    if (_havaVeyaOkluzyonAlarmi) {
      durumRengi = const Color(0xFFEF4444);
      durumMetni = _serumModu
          ? 'ALARM: HATTA HAVA (AIR-IN-LINE) / OKLÜZYON!'
          : 'ALARM: ENJEKTÖR HATTI TIKALI (OKLÜZYON)!';
    } else if (_bitisAlarmi) {
      durumRengi = const Color(0xFFEF4444);
      durumMetni = _serumModu
          ? 'SERUM MAYİ TAMAMLANDI (KVO MODU)'
          : 'ENJEKTÖR İNFÜZYONU TAMAMLANDI';
    } else if (_bolusAktif) {
      durumRengi = Colors.amberAccent;
      durumMetni = _serumModu
          ? 'HIZLI BOLUS / MAYİ YÜKLEME (999 mL/sa)'
          : 'BOLUS / HAT DOLDURMA (400 mL/sa)';
    } else if (_yakinBitisUyarisi) {
      durumRengi = Colors.amberAccent;
      durumMetni = _serumModu
          ? 'UYARI: SERUM BİTMEK ÜZERE (< 15 mL)'
          : 'UYARI: ENJEKTÖR BİTMEK ÜZERE (< 3 mL)';
    } else if (_calisiyor) {
      durumRengi = const Color(0xFF10B981);
      durumMetni = _serumModu ? 'MAYİ İNFÜZYONU AKTİF' : 'PERFÜZÖR AKTİF';
    }

    double dolulukOrani = (_kalanHacimMl / _seciliHacim).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: const Color(0xFF090D16),
      appBar: AppBar(
        title: const Text(
          'İnfüzyon & Perfüzör Simülatörü',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16.5,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1E293B),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: () {
              setState(() {
                _havaVeyaOkluzyonAlarmi = !_havaVeyaOkluzyonAlarmi;
                if (_havaVeyaOkluzyonAlarmi) {
                  _calisiyor = false;
                  _bolusAktif = false;
                  _alarmSusturuldu = false;
                }
              });
            },
            icon: Icon(
              Icons.warning_amber_rounded,
              color: _havaVeyaOkluzyonAlarmi
                  ? Colors.redAccent
                  : Colors.white54,
              size: 18,
            ),
            label: Text(
              _havaVeyaOkluzyonAlarmi
                  ? 'Alarmı Sıfırla'
                  : (_serumModu ? 'Hava/Oklüzyon' : 'Oklüzyon Test'),
              style: TextStyle(
                color: _havaVeyaOkluzyonAlarmi
                    ? Colors.redAccent
                    : Colors.white60,
                fontSize: 11.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          12,
          10,
          12,
          MediaQuery.of(context).padding.bottom + 20,
        ),
        physics: const BouncingScrollPhysics(),
        children: [
          // ===================================================================
          // 1. ÜST BÖLÜM: POMPA MODU (SERUM SETİ / ENJEKTÖR) VE HACİM SEÇİMİ
          // ===================================================================
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              children: [
                // MOD SEÇİCİ SEKMELER
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _pompaModuDegistir(true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: _serumModu
                                ? const Color(0xFF0284C7)
                                : const Color(0xFF0F172A),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: _serumModu
                                  ? Colors.lightBlueAccent
                                  : Colors.white12,
                              width: 1.5,
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.water_drop_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Serum Mayi (Set)',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _pompaModuDegistir(false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: !_serumModu
                                ? const Color(0xFF7C3AED)
                                : const Color(0xFF0F172A),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: !_serumModu
                                  ? Colors.purpleAccent
                                  : Colors.white12,
                              width: 1.5,
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.vaccines_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Enjektör (Perfüzör)',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // HACİM BUTONLARI (100/250/500/1000 mL veya 50/20/10 mL)
                Row(
                  children: _mevcutHacimSecenekleri.map((hacim) {
                    final secili = _seciliHacim == hacim;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: GestureDetector(
                          onTap: () => _hacimSec(hacim),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: secili
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: secili
                                    ? Colors.greenAccent
                                    : Colors.white24,
                                width: 1.3,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '$hacim mL',
                              style: TextStyle(
                                color: secili ? Colors.white : Colors.white70,
                                fontWeight: FontWeight.w900,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ===================================================================
          // 2. ORTA BÖLÜM: GERÇEK CİHAZ GÖVDESİ VE LCD EKRAN
          // ===================================================================
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF161E2E),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: _havaVeyaOkluzyonAlarmi || _bitisAlarmi
                    ? Colors.redAccent
                    : (_calisiyor
                          ? Colors.greenAccent
                          : const Color(0xFF475569)),
                width: 2.2,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black54,
                  blurRadius: 16,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                // CİHAZ BAŞLIĞI VE AKIŞ LEDLERİ
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _serumModu
                              ? Icons.vaccines_rounded
                              : Icons.water_drop_rounded,
                          color: Colors.cyanAccent,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _serumModu
                              ? 'INFUSOMAT VOLÜMETRİK 112'
                              : 'PERFUSOR SPACE 112',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w900,
                            fontSize: 11.5,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: List.generate(4, (index) {
                        bool aktifLed = _calisiyor && index == _animasyonAdimi;
                        return Container(
                          width: 10,
                          height: 6,
                          margin: const EdgeInsets.only(left: 4),
                          decoration: BoxDecoration(
                            color: _havaVeyaOkluzyonAlarmi
                                ? Colors.redAccent
                                : (aktifLed
                                      ? Colors.greenAccent
                                      : Colors.white12),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // ALARM / DURUM ŞERİDİ
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: durumRengi.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: durumRengi.withValues(alpha: 0.7),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _havaVeyaOkluzyonAlarmi || _bitisAlarmi
                            ? Icons.notifications_active_rounded
                            : (_calisiyor
                                  ? Icons.play_circle_fill_rounded
                                  : Icons.pause_circle_filled_rounded),
                        color: durumRengi,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          durumMetni,
                          style: TextStyle(
                            color: durumRengi,
                            fontWeight: FontWeight.w900,
                            fontSize: 11.5,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // DİJİTAL LCD EKRAN (RATE, VTBI, GİDEN, KALAN SÜRE)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF030A12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.cyanAccent.withValues(alpha: 0.35),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      // AKIŞ HIZI (mL/saat) KUTUSU
                      GestureDetector(
                        onTap: () => setState(() => _seciliKutu = 'RATE'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: _seciliKutu == 'RATE'
                                ? Colors.cyanAccent.withValues(alpha: 0.12)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: _seciliKutu == 'RATE'
                                  ? Colors.cyanAccent
                                  : Colors.white12,
                              width: _seciliKutu == 'RATE' ? 1.8 : 1.0,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'AKIŞ HIZI (RATE)',
                                    style: TextStyle(
                                      color: Colors.cyanAccent,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Makro Set: ~$_damlaDk damla/dk',
                                    style: const TextStyle(
                                      color: Colors.white54,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    _bolusAktif
                                        ? (_serumModu ? '999.0' : '400.0')
                                        : _akisHiziMlSaat.toStringAsFixed(1),
                                    style: TextStyle(
                                      color: _bolusAktif
                                          ? Colors.amberAccent
                                          : (_calisiyor
                                                ? Colors.greenAccent
                                                : Colors.white),
                                      fontSize: 40,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const Text(
                                    'mL/sa',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // ALT 3'LÜ LCD GÖSTERGE
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => _seciliKutu = 'VTBI'),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: _seciliKutu == 'VTBI'
                                      ? Colors.amberAccent.withValues(
                                          alpha: 0.14,
                                        )
                                      : const Color(0xFF0A1424),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: _seciliKutu == 'VTBI'
                                        ? Colors.amberAccent
                                        : Colors.white12,
                                    width: _seciliKutu == 'VTBI' ? 1.8 : 1.0,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    const Text(
                                      'VTBI (Hedef)',
                                      style: TextStyle(
                                        color: Colors.amberAccent,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${_hedefHacimVtbi.toStringAsFixed(0)} mL',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0A1424),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.white12),
                              ),
                              child: Column(
                                children: [
                                  const Text(
                                    'GİDEN MAYİ',
                                    style: TextStyle(
                                      color: Colors.white60,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${_gidenHacimMl.toStringAsFixed(1)} mL',
                                    style: const TextStyle(
                                      color: Colors.lightBlueAccent,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0A1424),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.white12),
                              ),
                              child: Column(
                                children: [
                                  const Text(
                                    'KALAN SÜRE',
                                    style: TextStyle(
                                      color: Colors.white60,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _kalanSureMetni,
                                    style: const TextStyle(
                                      color: Colors.greenAccent,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // ===============================================================
                // GÖRSEL SİMÜLASYON: SERUM TORBASI + DAMLA ODACIĞI VEYA ENJEKTÖR
                // ===============================================================
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _serumModu
                                ? 'Serum Torbası Kalan: ${_kalanHacimMl.toStringAsFixed(1)} mL'
                                : 'Enjektör İçi Kalan: ${_kalanHacimMl.toStringAsFixed(1)} mL',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Kapasite: $_seciliHacim mL',
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 11.5,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      if (_serumModu)
                        _buildSerumVeDamlaOdacigiGorseli(dolulukOrani)
                      else
                        _buildEnjektorPistonGorseli(dolulukOrani),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // CİHAZ MEMBRAN TUŞ TAKIMI
                Row(
                  children: _serumModu
                      ? [
                          _buildMembranHizTusu(
                            '- 100',
                            () => _degerDegistir(-100.0),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '- 10',
                            () => _degerDegistir(-10.0),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '- 1',
                            () => _degerDegistir(-1.0),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '+ 1',
                            () => _degerDegistir(1.0),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '+ 10',
                            () => _degerDegistir(10.0),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '+ 100',
                            () => _degerDegistir(100.0),
                          ),
                        ]
                      : [
                          _buildMembranHizTusu(
                            '- 10',
                            () => _degerDegistir(-10.0),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '- 1.0',
                            () => _degerDegistir(-1.0),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '- 0.1',
                            () => _degerDegistir(-0.1),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '+ 0.1',
                            () => _degerDegistir(0.1),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '+ 1.0',
                            () => _degerDegistir(1.0),
                          ),
                          const SizedBox(width: 5),
                          _buildMembranHizTusu(
                            '+ 10',
                            () => _degerDegistir(10.0),
                          ),
                        ],
                ),
                const SizedBox(height: 12),

                // FİZİKSEL ANA KONTROL TUŞLARI (START / STOP / BOLUS / SUSTUR / SIFIRLA)
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: GestureDetector(
                        onTap: () {
                          if (_havaVeyaOkluzyonAlarmi) return;
                          setState(() {
                            if (_bitisAlarmi) _gidenHacimMl = 0.0;
                            _calisiyor = !_calisiyor;
                            if (!_calisiyor) _bolusAktif = false;
                          });
                        },
                        child: Container(
                          height: 54,
                          decoration: BoxDecoration(
                            color: _calisiyor
                                ? const Color(0xFFDC2626)
                                : const Color(0xFF059669),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.white38,
                              width: 1.5,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                _calisiyor
                                    ? Icons.stop_rounded
                                    : Icons.play_arrow_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                              Text(
                                _calisiyor ? 'STOP' : 'START',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: GestureDetector(
                        onTapDown: (_) {
                          if (_havaVeyaOkluzyonAlarmi) return;
                          setState(() {
                            _calisiyor = true;
                            _bolusAktif = true;
                          });
                        },
                        onTapUp: (_) => setState(() => _bolusAktif = false),
                        onTapCancel: () => setState(() => _bolusAktif = false),
                        child: Container(
                          height: 54,
                          decoration: BoxDecoration(
                            color: _bolusAktif
                                ? Colors.amber
                                : const Color(0xFF263244),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.amberAccent,
                              width: 1.5,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.fast_forward_rounded,
                                color: _bolusAktif
                                    ? Colors.black
                                    : Colors.amberAccent,
                                size: 20,
                              ),
                              Text(
                                _serumModu ? 'HIZLI BOLUS' : 'BOLUS / PURGE',
                                style: TextStyle(
                                  color: _bolusAktif
                                      ? Colors.black
                                      : Colors.amberAccent,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(
                          () => _alarmSusturuldu = !_alarmSusturuldu,
                        ),
                        child: Container(
                          height: 54,
                          decoration: BoxDecoration(
                            color: _alarmSusturuldu
                                ? const Color(0xFFB45309)
                                : const Color(0xFF263244),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white24),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                _alarmSusturuldu
                                    ? Icons.notifications_off_rounded
                                    : Icons.notifications_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                              const Text(
                                'SUSTUR',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 9.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: _sistemiSifirla,
                        child: Container(
                          height: 54,
                          decoration: BoxDecoration(
                            color: const Color(0xFF263244),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white24),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.refresh_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                              Text(
                                'SIFIRLA',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 9.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ===================================================================
          // 3. ALT BÖLÜM: KISA KULLANIM BİLGİSİ
          // ===================================================================
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white12),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.touch_app_rounded,
                  color: Colors.cyanAccent,
                  size: 20,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Üstten Serum Seti (100-1000 mL) veya Enjektör (10-50 mL) seçin. Ekranda AKIŞ HIZI veya VTBI kutusuna dokunup +/- tuşlarıyla mayi hızını ayarlayın.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      height: 1.35,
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

  // SERUM TORBASI + DAMLA ODACIĞI (DRIP CHAMBER) GÖRSELİ
  Widget _buildSerumVeDamlaOdacigiGorseli(double dolulukOrani) {
    return Row(
      children: [
        // SERUM TORBASI (YATAY DOLULUK BARI)
        Expanded(
          flex: 7,
          child: Container(
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.lightBlueAccent.withValues(alpha: 0.6),
                width: 1.5,
              ),
            ),
            child: Stack(
              children: [
                FractionallySizedBox(
                  widthFactor: dolulukOrani,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0369A1), Color(0xFF38BDF8)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    'SERUM MAYİ TORBASI (%${(dolulukOrani * 100).round()})',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w900,
                      shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        // DAMLA ODACIĞI (DRIP CHAMBER) SENSÖRÜ
        Expanded(
          flex: 3,
          child: Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _calisiyor ? Colors.greenAccent : Colors.white24,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.water_drop_rounded,
                  size: 16,
                  color: _calisiyor && (_animasyonAdimi % 2 == 0)
                      ? Colors.cyanAccent
                      : Colors.white24,
                ),
                const SizedBox(width: 4),
                Text(
                  _calisiyor ? 'DAMLA' : 'KAPALI',
                  style: TextStyle(
                    color: _calisiyor ? Colors.greenAccent : Colors.white54,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ENJEKTÖR + PİSTON GÖRSELİ
  Widget _buildEnjektorPistonGorseli(double dolulukOrani) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 12,
          decoration: const BoxDecoration(
            color: Colors.white54,
            borderRadius: BorderRadius.horizontal(left: Radius.circular(3)),
          ),
        ),
        Expanded(
          flex: 7,
          child: Container(
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.white54, width: 1.5),
            ),
            child: Stack(
              children: [
                FractionallySizedBox(
                  widthFactor: dolulukOrani,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6D28D9), Color(0xFFA855F7)],
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                    5,
                    (_) =>
                        Container(width: 1, height: 10, color: Colors.white38),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Row(
            children: [
              Expanded(child: Container(height: 8, color: Colors.white38)),
              Container(
                width: 10,
                height: 28,
                decoration: BoxDecoration(
                  color: Colors.purpleAccent,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMembranHizTusu(String etiket, VoidCallback onTap) {
    return Expanded(
      child: Material(
        color: const Color(0xFF263244),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 11),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white24),
            ),
            alignment: Alignment.center,
            child: Text(
              etiket,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 11,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

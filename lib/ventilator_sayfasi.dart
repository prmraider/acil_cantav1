import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

class VentilatorSayfasi extends StatefulWidget {
  const VentilatorSayfasi({super.key});

  @override
  State<VentilatorSayfasi> createState() => _VentilatorSayfasiState();
}

class _VentilatorSayfasiState extends State<VentilatorSayfasi> {
  // 1. HASTA BİLGİLERİ (ÜST PANEL)
  bool _erkekMi = true;
  double _boyCm = 175;
  double _gercekKilo = 80;

  // 2. VENTİLATÖR CİHAZ PARAMETRELERİ
  String _mod = 'IPPV (VCV)'; // IPPV (VCV), PCV, SIMV, CPAP
  int _vt = 460; // mL
  int _frekans = 14; // /dk
  int _peep = 5; // cmH2O
  int _fio2 = 50; // %
  int _pMax = 35; // Maksimum Tepe Basınç Limiti (cmH2O)
  int _pinsp = 16; // PCV için basınç
  String _ieOrani = '1:2.0'; // 1:1.5, 1:2.0, 1:2.5
  String _aktifTus = 'VT'; // VT, FREQ, PEEP, FIO2, PMAX

  bool _calisiyor = true;
  bool _yuzdeYuzO2Aktif = false;
  bool _manuelSolukVeriliyor = false;

  double _faz = 0.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _onerilenleriCihazaUygula(bildirimGoster: false);
    _timer = Timer.periodic(const Duration(milliseconds: 40), (_) {
      if (_calisiyor && mounted) {
        setState(() {
          _faz += 0.04;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // HESAPLAMALAR (Devine Formülü ile İdeal Vücut Ağırlığı)
  double get _ibw {
    double baz = _erkekMi ? 50.0 : 45.5;
    double fark = math.max(0.0, _boyCm - 152.4);
    return baz + 0.91 * fark;
  }

  bool get _obezMi => _gercekKilo > (_ibw * 1.25);

  int get _onerilenVt {
    // Akciğer koruyucu strateji: 6.5 mL/kg (IBW üzerinden)
    int ham = (_ibw * 6.5).round();
    return ((ham ~/ 10) * 10).clamp(200, 800);
  }

  int get _onerilenFrekans {
    if (_ibw < 55) return 16;
    if (_ibw > 80) return 12;
    return 14;
  }

  int get _onerilenPeep => _obezMi ? 8 : 5;

  double get _dakikaVent => (_vt * _frekans) / 1000.0;

  int get _anlikPpeak {
    if (_manuelSolukVeriliyor) return (_peep + 18).clamp(15, _pMax);
    if (_mod == 'PCV') return _peep + _pinsp;
    if (_mod == 'CPAP') return _peep + 3;
    return (_peep + (_vt / 32.0) + (_obezMi ? 4 : 0)).round();
  }

  bool get _basincAlarmi => _calisiyor && _anlikPpeak >= _pMax;

  void _onerilenleriCihazaUygula({bool bildirimGoster = true}) {
    setState(() {
      _mod = 'IPPV (VCV)';
      _vt = _onerilenVt;
      _frekans = _onerilenFrekans;
      _peep = _onerilenPeep;
      _fio2 = 50;
      _pMax = 35;
      _ieOrani = '1:2.0';
      _calisiyor = true;
    });

    if (bildirimGoster && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Önerilen ayarlar cihaza aktarıldı: VT $_onerilenVt mL • f $_onerilenFrekans • PEEP $_onerilenPeep',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFF059669),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _tusIleDegerDegistir(int yon) {
    setState(() {
      if (_aktifTus == 'VT') {
        if (_mod == 'PCV') {
          _pinsp = (_pinsp + yon).clamp(8, 35);
        } else {
          _vt = (_vt + (yon * 10)).clamp(150, 850);
        }
      } else if (_aktifTus == 'FREQ') {
        _frekans = (_frekans + yon).clamp(6, 35);
      } else if (_aktifTus == 'PEEP') {
        _peep = (_peep + yon).clamp(0, 20);
      } else if (_aktifTus == 'FIO2') {
        _yuzdeYuzO2Aktif = false;
        _fio2 = (_fio2 + (yon * 5)).clamp(21, 100);
      } else if (_aktifTus == 'PMAX') {
        _pMax = (_pMax + yon).clamp(20, 50);
      }
    });
  }

  void _ieDongusu() {
    setState(() {
      if (_ieOrani == '1:1.5') {
        _ieOrani = '1:2.0';
      } else if (_ieOrani == '1:2.0') {
        _ieOrani = '1:2.5';
      } else {
        _ieOrani = '1:1.5';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1120),
      appBar: AppBar(
        title: const Text(
          'Saha Transport Ventilatörü',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1E293B),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          12,
          10,
          12,
          MediaQuery.of(context).padding.bottom + 24,
        ),
        physics: const BouncingScrollPhysics(),
        children: [
          // ===================================================================
          // 1. ÜST BÖLÜM: HASTA BİLGİLERİ (CİNSİYET, BOY, KİLO)
          // ===================================================================
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.lightBlueAccent.withValues(alpha: 0.35),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.person_search_rounded,
                      color: Colors.lightBlueAccent,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '1. Hasta Bilgilerini Girin',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14.5,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.greenAccent.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'İdeal Kilo (IBW): ${_ibw.toStringAsFixed(1)} kg',
                        style: const TextStyle(
                          color: Colors.greenAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // CİNSİYET BUTONLARI
                Row(
                  children: [
                    Expanded(
                      child: _buildCinsiyetButonu(
                        etiket: 'Erkek',
                        ikon: Icons.male_rounded,
                        secili: _erkekMi,
                        aktifRenk: const Color(0xFF0284C7),
                        onTap: () => setState(() => _erkekMi = true),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildCinsiyetButonu(
                        etiket: 'Kadın',
                        ikon: Icons.female_rounded,
                        secili: !_erkekMi,
                        aktifRenk: const Color(0xFFDB2777),
                        onTap: () => setState(() => _erkekMi = false),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // BOY VE GERÇEK KİLO SLIDERLARI (YAN YANA KOMPAKT)
                Row(
                  children: [
                    Expanded(
                      child: _buildMiniSlider(
                        baslik: 'Boy',
                        degerMetni: '${_boyCm.round()} cm',
                        deger: _boyCm,
                        min: 140,
                        max: 210,
                        renk: Colors.lightBlueAccent,
                        onChanged: (v) => setState(() => _boyCm = v),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildMiniSlider(
                        baslik: 'Gerçek Kilo',
                        degerMetni: '${_gercekKilo.round()} kg',
                        deger: _gercekKilo,
                        min: 35,
                        max: 180,
                        renk: _obezMi ? Colors.amberAccent : Colors.tealAccent,
                        onChanged: (v) => setState(() => _gercekKilo = v),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ===================================================================
          // 2. ORTA BÖLÜM: GERÇEK VENTİLATÖR CİHAZ PANELİ VE FİZİKSEL TUŞLAR
          // ===================================================================
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF161E2E),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF475569), width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black54,
                  blurRadius: 14,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              children: [
                // CİHAZ ÜST MARKA / ALARM LED ŞERİDİ
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.air_rounded,
                          color: Colors.cyanAccent,
                          size: 18,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'MED-VENT PRO 112',
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: _basincAlarmi
                            ? const Color(0xFFDC2626)
                            : (_calisiyor
                                  ? const Color(0xFF065F46)
                                  : const Color(0xFFB45309)),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _basincAlarmi
                            ? 'ALARM: Ppeak LİMİTİ!'
                            : (_calisiyor ? 'AKTİF VENTİLASYON' : 'STANDBY'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 10.5,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // FİZİKSEL MOD SEÇİM TUŞLARI (LED IŞIKLI)
                Row(
                  children: ['IPPV (VCV)', 'PCV', 'SIMV', 'CPAP'].map((m) {
                    final secili = _mod == m;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: GestureDetector(
                          onTap: () => setState(() => _mod = m),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: secili
                                  ? const Color(0xFF0F172A)
                                  : const Color(0xFF263244),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: secili
                                    ? Colors.greenAccent
                                    : Colors.white24,
                                width: secili ? 1.8 : 1.0,
                              ),
                            ),
                            child: Column(
                              children: [
                                // LED IŞIK GÖSTERGESİ
                                Container(
                                  width: 14,
                                  height: 4,
                                  margin: const EdgeInsets.only(bottom: 4),
                                  decoration: BoxDecoration(
                                    color: secili
                                        ? Colors.greenAccent
                                        : Colors.black45,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                Text(
                                  m,
                                  style: TextStyle(
                                    color: secili
                                        ? Colors.white
                                        : Colors.white60,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),

                // CİHAZ LCD MONİTÖR EKRANI (CANLI EĞRİLER + ANLIK DEĞERLER)
                Container(
                  height: 145,
                  decoration: BoxDecoration(
                    color: const Color(0xFF030A12),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.cyanAccent.withValues(alpha: 0.4),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 7,
                        child: CustomPaint(
                          painter: _SahaVentilatorPainter(
                            faz: _faz,
                            frekans: _frekans,
                            pPeak: _anlikPpeak,
                            peep: _peep,
                            calisiyor: _calisiyor,
                            mod: _mod,
                          ),
                          child: Container(),
                        ),
                      ),
                      Container(
                        width: 86,
                        decoration: const BoxDecoration(
                          color: Color(0xFF091322),
                          border: Border(
                            left: BorderSide(color: Colors.white12),
                          ),
                          borderRadius: BorderRadius.horizontal(
                            right: Radius.circular(9),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 6,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildLcdOlcum(
                              'Ppeak',
                              '$_anlikPpeak',
                              'cmH2O',
                              _basincAlarmi
                                  ? Colors.redAccent
                                  : Colors.amberAccent,
                            ),
                            const Divider(color: Colors.white12, height: 2),
                            _buildLcdOlcum(
                              'MV',
                              _dakikaVent.toStringAsFixed(1),
                              'L/dk',
                              Colors.greenAccent,
                            ),
                            const Divider(color: Colors.white12, height: 2),
                            _buildLcdOlcum(
                              'VTe',
                              _calisiyor ? '$_vt' : '0',
                              'mL',
                              Colors.lightBlueAccent,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // FİZİKSEL MEMBRAN PARAMETRE TUŞLARI (6 TUŞLU CİHAZ PANELİ)
                Row(
                  children: [
                    _buildFizikselParametreTusu(
                      kod: 'VT',
                      baslik: _mod == 'PCV' ? 'Pinsp' : 'VT',
                      deger: _mod == 'PCV' ? '$_pinsp' : '$_vt',
                      birim: _mod == 'PCV' ? 'cmH2O' : 'mL',
                      renk: Colors.lightBlueAccent,
                    ),
                    const SizedBox(width: 6),
                    _buildFizikselParametreTusu(
                      kod: 'FREQ',
                      baslik: 'Freq',
                      deger: '$_frekans',
                      birim: '/dk',
                      renk: Colors.greenAccent,
                    ),
                    const SizedBox(width: 6),
                    _buildFizikselParametreTusu(
                      kod: 'PEEP',
                      baslik: 'PEEP',
                      deger: '$_peep',
                      birim: 'cmH2O',
                      renk: Colors.amberAccent,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _buildFizikselParametreTusu(
                      kod: 'FIO2',
                      baslik: 'FiO2',
                      deger: _yuzdeYuzO2Aktif ? '%100' : '%$_fio2',
                      birim: 'O2',
                      renk: Colors.cyanAccent,
                    ),
                    const SizedBox(width: 6),
                    _buildFizikselParametreTusu(
                      kod: 'PMAX',
                      baslik: 'Pmax',
                      deger: '$_pMax',
                      birim: 'Limit',
                      renk: Colors.redAccent,
                    ),
                    const SizedBox(width: 6),
                    // I:E ORANI TUŞU (DOKUNUNCA DEĞİŞİR)
                    Expanded(
                      child: GestureDetector(
                        onTap: _ieDongusu,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF263244),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white24,
                              width: 1.2,
                            ),
                          ),
                          child: Column(
                            children: [
                              const Text(
                                'I:E Oranı',
                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _ieOrani,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const Text(
                                'Dokun Değiş',
                                style: TextStyle(
                                  color: Colors.white38,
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
                const SizedBox(height: 10),

                // ALT FİZİKSEL KONTROL TUŞLARI (- / + / 100% O2 / MANÜEL SOLUK / START-STOP)
                Row(
                  children: [
                    // AZALT TUŞU (-)
                    _buildMembranButon(
                      ikon: Icons.remove_rounded,
                      etiket: 'AZALT',
                      renk: const Color(0xFF334155),
                      onTap: () => _tusIleDegerDegistir(-1),
                    ),
                    const SizedBox(width: 6),
                    // ARTIR TUŞU (+)
                    _buildMembranButon(
                      ikon: Icons.add_rounded,
                      etiket: 'ARTIR',
                      renk: const Color(0xFF0284C7),
                      onTap: () => _tusIleDegerDegistir(1),
                    ),
                    const SizedBox(width: 6),
                    // 100% O2 YIKAMA TUŞU
                    _buildMembranButon(
                      etiket: '%100 O2',
                      altEtiket: _yuzdeYuzO2Aktif ? 'AÇIK' : 'KAPALI',
                      renk: _yuzdeYuzO2Aktif
                          ? const Color(0xFF0891B2)
                          : const Color(0xFF263244),
                      cerceveRengi: _yuzdeYuzO2Aktif
                          ? Colors.cyanAccent
                          : Colors.white24,
                      onTap: () =>
                          setState(() => _yuzdeYuzO2Aktif = !_yuzdeYuzO2Aktif),
                    ),
                    const SizedBox(width: 6),
                    // MANÜEL SOLUK (INSP HOLD / MANUAL BREATH)
                    Expanded(
                      child: GestureDetector(
                        onTapDown: (_) =>
                            setState(() => _manuelSolukVeriliyor = true),
                        onTapUp: (_) =>
                            setState(() => _manuelSolukVeriliyor = false),
                        onTapCancel: () =>
                            setState(() => _manuelSolukVeriliyor = false),
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: _manuelSolukVeriliyor
                                ? Colors.amber
                                : const Color(0xFF263244),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.amberAccent.withValues(alpha: 0.6),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.touch_app_rounded,
                                color: _manuelSolukVeriliyor
                                    ? Colors.black
                                    : Colors.amberAccent,
                                size: 16,
                              ),
                              Text(
                                'MANÜEL',
                                style: TextStyle(
                                  color: _manuelSolukVeriliyor
                                      ? Colors.black
                                      : Colors.amberAccent,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    // START / STANDBY TUŞU
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _calisiyor = !_calisiyor),
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: _calisiyor
                                ? const Color(0xFFB45309)
                                : const Color(0xFF059669),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.white38),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                _calisiyor
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                              Text(
                                _calisiyor ? 'DURDUR' : 'BAŞLAT',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 10,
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

          const SizedBox(height: 14),

          // ===================================================================
          // 3. ALT BÖLÜM: KLİNİK AYAR REHBERİ (HANGİ AYARLAR YAPILMALI?)
          // ===================================================================
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.greenAccent.withValues(alpha: 0.4),
                width: 1.3,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.assignment_turned_in_rounded,
                      color: Colors.greenAccent,
                      size: 22,
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Bu Hasta İçin Yapılması Gereken Ayarlar',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // ÖNERİLEN DEĞERLER TABLOSU
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _buildRehberSatiri(
                        parametre: '1. Ventilasyon Modu:',
                        deger: 'IPPV (VCV - Hacim Kontrollü)',
                        aciklama:
                            'Entübe hastada başlangıç için en güvenli moddur.',
                      ),
                      const Divider(color: Colors.white12, height: 14),
                      _buildRehberSatiri(
                        parametre: '2. Tidal Volüm (VT):',
                        deger: '$_onerilenVt mL (6.5 mL/kg IBW)',
                        aciklama:
                            'Gerçek kiloya (${_gercekKilo.round()} kg) göre DEĞİL, ${_boyCm.round()} cm boyun ideal kilosuna (${_ibw.toStringAsFixed(1)} kg) göre verilir.',
                        vurguRenk: Colors.lightBlueAccent,
                      ),
                      const Divider(color: Colors.white12, height: 14),
                      _buildRehberSatiri(
                        parametre: '3. Solunum Sayısı (Freq):',
                        deger: '$_onerilenFrekans soluk / dk',
                        aciklama: 'ETCO2 35-45 mmHg aralığında kalacak şekilde takip edilir.',
                        vurguRenk: Colors.greenAccent,
                      ),
                      const Divider(color: Colors.white12, height: 14),
                      _buildRehberSatiri(
                        parametre: '4. PEEP Basıncı:',
                        deger: '$_onerilenPeep cmH2O',
                        aciklama: _obezMi
                            ? 'Hasta obez olduğu için (${_gercekKilo.round()} kg) göğüs duvarı basısını yenmek ve atelektaziyi önlemek için PEEP 8 cmH2O olarak artırılmalıdır!'
                            : 'Alveollerin sönmesini önlemek için standart 5 cmH2O başlanır.',
                        vurguRenk: _obezMi ? Colors.amberAccent : Colors.white,
                      ),
                      const Divider(color: Colors.white12, height: 14),
                      _buildRehberSatiri(
                        parametre: '5. FiO2 & Pmax Limiti:',
                        deger: '%50 O2 (SpO2 >%94) • Pmax 35 cmH2O',
                        aciklama: 'İlk entübasyonda %100 başlanıp SpO2 %94-98 olunca %50 seviyesine düşürülür.',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // TEK TUŞLA ÖNERİLEN AYARLARI CİHAZA AKTAR BUTONU
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () =>
                        _onerilenleriCihazaUygula(bildirimGoster: true),
                    icon: const Icon(Icons.auto_fix_high_rounded, size: 20),
                    label: const Text(
                      'Önerilen Ayarları Yukarıdaki Cihaza Uygula',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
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

  // YARDIMCI WIDGET'LAR
  Widget _buildCinsiyetButonu({
    required String etiket,
    required IconData ikon,
    required bool secili,
    required Color aktifRenk,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: secili ? aktifRenk : const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: secili ? Colors.white54 : Colors.white12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(ikon, color: Colors.white, size: 19),
            const SizedBox(width: 6),
            Text(
              etiket,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniSlider({
    required String baslik,
    required String degerMetni,
    required double deger,
    required double min,
    required double max,
    required Color renk,
    required ValueChanged<double> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 2),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                baslik,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                degerMetni,
                style: TextStyle(
                  color: renk,
                  fontWeight: FontWeight.w900,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: renk,
              inactiveTrackColor: Colors.white12,
              thumbColor: Colors.white,
              trackHeight: 4,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            ),
            child: Slider(
              value: deger,
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLcdOlcum(String baslik, String deger, String birim, Color renk) {
    return Column(
      children: [
        Text(
          baslik,
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          deger,
          style: TextStyle(
            color: renk,
            fontSize: 19,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(birim, style: const TextStyle(color: Colors.white38, fontSize: 9)),
      ],
    );
  }

  Widget _buildFizikselParametreTusu({
    required String kod,
    required String baslik,
    required String deger,
    required String birim,
    required Color renk,
  }) {
    final bool secili = _aktifTus == kod;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _aktifTus = kod),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          decoration: BoxDecoration(
            color: secili
                ? renk.withValues(alpha: 0.2)
                : const Color(0xFF263244),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: secili ? renk : Colors.white24,
              width: secili ? 2.2 : 1.0,
            ),
          ),
          child: Column(
            children: [
              Text(
                baslik,
                style: TextStyle(
                  color: secili ? renk : Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                deger,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                birim,
                style: const TextStyle(color: Colors.white54, fontSize: 9.5),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMembranButon({
    IconData? ikon,
    required String etiket,
    String? altEtiket,
    required Color renk,
    Color cerceveRengi = Colors.white24,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Material(
        color: renk,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: cerceveRengi),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (ikon != null) Icon(ikon, color: Colors.white, size: 20),
                Text(
                  etiket,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 10,
                  ),
                ),
                if (altEtiket != null)
                  Text(
                    altEtiket,
                    style: const TextStyle(
                      color: Colors.cyanAccent,
                      fontWeight: FontWeight.bold,
                      fontSize: 8.5,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRehberSatiri({
    required String parametre,
    required String deger,
    required String aciklama,
    Color vurguRenk = Colors.white,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              parametre,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              deger,
              style: TextStyle(
                color: vurguRenk,
                fontSize: 13.5,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          aciklama,
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 11.5,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

class _SahaVentilatorPainter extends CustomPainter {
  final double faz;
  final int frekans;
  final int pPeak;
  final int peep;
  final bool calisiyor;
  final String mod;

  _SahaVentilatorPainter({
    required this.faz,
    required this.frekans,
    required this.pPeak,
    required this.peep,
    required this.calisiyor,
    required this.mod,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 22) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    canvas.drawLine(
      Offset(0, size.height * 0.52),
      Offset(size.width, size.height * 0.52),
      gridPaint,
    );

    final pawPaint = Paint()
      ..color = Colors.amberAccent
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final flowPaint = Paint()
      ..color = Colors.cyanAccent
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final pawPath = Path();
    final flowPath = Path();

    double periyot = 60.0 / frekans;
    double pawTaban = size.height * 0.44;
    double flowTaban = size.height * 0.80;

    for (double x = 0; x <= size.width; x += 2) {
      double t = (x / size.width) * 8.0 + faz;
      double dongu = (t % periyot) / periyot;

      double pawDeger = peep.toDouble();
      double flowDeger = 0.0;

      if (calisiyor) {
        if (mod == 'CPAP') {
          pawDeger = peep + math.sin(t * 4) * 1.5;
          flowDeger = math.cos(t * 4) * 0.45;
        } else if (dongu < 0.33) {
          double inspNorm = dongu / 0.33;
          pawDeger = peep + (pPeak - peep) * math.sin(inspNorm * math.pi * 0.5);
          flowDeger = 1.0;
        } else if (dongu < 0.75) {
          double ekspNorm = (dongu - 0.33) / 0.42;
          pawDeger = peep + (pPeak - peep) * 0.22 * math.exp(-ekspNorm * 5);
          flowDeger = -0.85 * math.exp(-ekspNorm * 4);
        }
      }

      double yPaw = pawTaban - (pawDeger * 1.6);
      double yFlow = flowTaban - (flowDeger * 22.0);

      if (x == 0) {
        pawPath.moveTo(x, yPaw);
        flowPath.moveTo(x, yFlow);
      } else {
        pawPath.lineTo(x, yPaw);
        flowPath.lineTo(x, yFlow);
      }
    }

    canvas.drawPath(pawPath, pawPaint);
    canvas.drawPath(flowPath, flowPaint);

    final tp1 = TextPainter(
      text: const TextSpan(
        text: 'Paw (cmH2O)',
        style: TextStyle(
          color: Colors.amberAccent,
          fontSize: 9.5,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp1.paint(canvas, const Offset(6, 4));

    final tp2 = TextPainter(
      text: const TextSpan(
        text: 'Flow (L/dk)',
        style: TextStyle(
          color: Colors.cyanAccent,
          fontSize: 9.5,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp2.paint(canvas, Offset(6, size.height * 0.54));
  }

  @override
  bool shouldRepaint(covariant _SahaVentilatorPainter oldDelegate) => true;
}

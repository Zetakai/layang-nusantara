import 'dart:math';

import 'package:flutter/material.dart';

import '../game/gambar.dart';
import '../services/save_manager.dart';
import '../tema/warna.dart';
import '../widgets/judul_game.dart';
import 'menu_utama.dart';

/// Tampilan pembuka. Selama animasi berjalan, data progres pemain
/// dimuat. Setelah keduanya selesai, pindah ke menu utama.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // Animasi masuk dijalankan sekali.
  late final AnimationController _masuk = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3000),
  );

  // Animasi goyang layangan dan geser awan, diulang terus.
  late final AnimationController _goyang = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..repeat();

  late final Animation<double> _skalaLayangan = CurvedAnimation(
    parent: _masuk,
    curve: const Interval(0.0, 0.4, curve: Curves.elasticOut),
  );
  late final Animation<double> _munculJudul = CurvedAnimation(
    parent: _masuk,
    curve: const Interval(0.15, 0.45, curve: Curves.easeOut),
  );
  late final Animation<double> _muatan = CurvedAnimation(
    parent: _masuk,
    curve: const Interval(0.25, 0.95, curve: Curves.easeInOut),
  );
  late final Animation<double> _munculBawah = CurvedAnimation(
    parent: _masuk,
    curve: const Interval(0.4, 0.7, curve: Curves.easeOut),
  );

  @override
  void initState() {
    super.initState();
    _mulai();
  }

  Future<void> _mulai() async {
    // Animasi dan pemuatan data berjalan bersamaan.
    await Future.wait([_masuk.forward().orCancel, SaveManager.muat()]);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (_, _, _) => const MenuUtama(),
        transitionsBuilder: (_, animasi, _, anak) =>
            FadeTransition(opacity: animasi, child: anak),
      ),
    );
  }

  @override
  void dispose() {
    _masuk.dispose();
    _goyang.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final layar = MediaQuery.sizeOf(context);
    final ukuranJudul = min(52.0, layar.width * 0.12);
    // Layangan diperkecil di layar yang pendek.
    final skala = (layar.height / 900).clamp(0.6, 1.0);

    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([_masuk, _goyang]),
        builder: (context, _) {
          final putaran = _goyang.value * 2 * pi;
          return DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Warna.langitAtas, Warna.langitBawah],
              ),
            ),
            child: Stack(
              children: [
                // Dua awan yang bergeser pelan ke kiri.
                _awan(layar, 0.08, 0.10, 0.36, putaran, 0),
                _awan(layar, 0.62, 0.24, 0.26, putaran, 1.5),
                SafeArea(
                  child: SizedBox.expand(
                    child: Column(
                      children: [
                        const Spacer(flex: 3),
                        Opacity(
                          opacity: _munculJudul.value,
                          child: Transform.translate(
                            offset: Offset(0, 30 * (1 - _munculJudul.value)),
                            child: JudulGame(ukuran: ukuranJudul),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Transform.translate(
                          offset: Offset(0, sin(putaran * 2) * 6),
                          child: Transform.rotate(
                            angle: sin(putaran) * 0.08,
                            child: Transform.scale(
                              scale: _skalaLayangan.value,
                              child: CustomPaint(
                                size: Size(96 * skala, 300 * skala),
                                painter: _PelukisLayangan(fase: putaran * 3),
                              ),
                            ),
                          ),
                        ),
                        const Spacer(flex: 2),
                        Opacity(
                          opacity: _munculBawah.value,
                          child: _BarMuat(nilai: _muatan.value),
                        ),
                        const SizedBox(height: 28),
                        Opacity(
                          opacity: _munculBawah.value,
                          child: const Text(
                            'IF140 Pemrograman Game Mobile\n'
                            'Informatika ITTS',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.4,
                              color: Color(0xFF334155),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _awan(
    Size layar,
    double x,
    double y,
    double lebar,
    double putaran,
    double beda,
  ) {
    final w = layar.width * lebar;
    return Positioned(
      left: layar.width * x + sin(putaran + beda) * 14,
      top: layar.height * y,
      child: CustomPaint(size: Size(w, w * 0.6), painter: _PelukisAwan()),
    );
  }
}

/// Bar pemuatan dengan tulisan di bawahnya.
class _BarMuat extends StatelessWidget {
  const _BarMuat({required this.nilai});

  final double nilai;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 220,
          height: 16,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: nilai.clamp(0.02, 1.0),
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Warna.tombolMain,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          nilai >= 0.99
              ? 'Siap terbang!'
              : 'Memuat... ${(nilai * 100).round()}%',
          style: const TextStyle(fontSize: 16, color: Warna.judul),
        ),
      ],
    );
  }
}

class _PelukisLayangan extends CustomPainter {
  _PelukisLayangan({required this.fase});

  final double fase;

  @override
  void paint(Canvas canvas, Size size) {
    final ukuranLayangan = Size(size.width, size.width / 0.74);
    gambarEkor(
      canvas,
      Offset(size.width / 2, ukuranLayangan.height),
      panjang: size.height - ukuranLayangan.height,
      fase: fase,
      ayunan: size.width * 0.2,
      tebal: 3,
    );
    gambarLayangan(canvas, ukuranLayangan);
  }

  @override
  bool shouldRepaint(_PelukisLayangan lama) => lama.fase != fase;
}

class _PelukisAwan extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) => gambarAwan(canvas, size);

  @override
  bool shouldRepaint(_PelukisAwan lama) => false;
}

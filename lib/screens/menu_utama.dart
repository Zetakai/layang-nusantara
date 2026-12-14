import 'dart:math';

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../game/menu_latar_game.dart';
import '../services/save_manager.dart';
import '../tema/warna.dart';
import '../widgets/judul_game.dart';
import '../widgets/tombol_menu.dart';
import 'halaman_segera.dart';

/// Menu utama: judul, layangan beranimasi, tombol MAIN, TANPA BATAS,
/// dan LEMARI LAYANGAN. Ikon lencana dan pengaturan ada di pojok atas.
///
/// Latar belakangnya adalah game Flame ([MenuLatarGame]), sedangkan
/// judul dan tombol adalah widget Flutter biasa yang ditumpuk di atasnya.
class MenuUtama extends StatefulWidget {
  const MenuUtama({super.key});

  @override
  State<MenuUtama> createState() => _MenuUtamaState();
}

class _MenuUtamaState extends State<MenuUtama>
    with SingleTickerProviderStateMixin {
  // Game dibuat sekali di sini, bukan di build(), supaya tidak
  // dibuat ulang setiap layar digambar ulang.
  final _game = MenuLatarGame();

  late final AnimationController _masuk = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..forward();

  @override
  void dispose() {
    _masuk.dispose();
    super.dispose();
  }

  /// Membuka halaman lain. Game latar dijeda selama halaman itu
  /// terbuka supaya tidak memakai baterai.
  Future<void> _buka(String judul, IconData ikon) async {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    _game.pauseEngine();
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HalamanSegera(judul: judul, ikon: ikon),
      ),
    );
    _game.resumeEngine();
    if (mounted) setState(() {});
  }

  void _tekanTanpaBatas() {
    if (!SaveManager.tanpaBatasTerbuka) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              'Mode Tanpa Batas terbuka setelah Stage 1 selesai.',
              style: TextStyle(fontSize: 16),
            ),
          ),
        );
      return;
    }
    _buka('Mode Tanpa Batas', Icons.all_inclusive_rounded);
  }

  Future<void> _tanyaKeluar() async {
    final keluar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar dari game?'),
        content: const Text('Progres kamu tetap tersimpan di perangkat.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('TIDAK'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('KELUAR'),
          ),
        ],
      ),
    );
    if (keluar == true) SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (sudahKembali, _) {
        if (!sudahKembali) _tanyaKeluar();
      },
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, batas) {
            final w = batas.maxWidth;
            final h = batas.maxHeight;
            final tinggiTombol = (h * 0.068).clamp(50.0, 62.0);
            final lebarTombol = min(w * 0.74, 320.0);

            return Stack(
              children: [
                Positioned.fill(child: GameWidget(game: _game)),

                // Baris atas: lencana, kertas warna, pengaturan.
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: _muncul(
                        0.55,
                        0.95,
                        geserY: -30,
                        anak: Row(
                          children: [
                            TombolBulat(
                              ikon: Icons.emoji_events_rounded,
                              label: 'Lencana & Skor',
                              onTekan: () => _buka(
                                'Lencana & Skor',
                                Icons.emoji_events_rounded,
                              ),
                            ),
                            const Spacer(),
                            _JumlahKertas(jumlah: SaveManager.kertasWarna),
                            const Spacer(),
                            TombolBulat(
                              ikon: Icons.settings_rounded,
                              label: 'Pengaturan',
                              onTekan: () =>
                                  _buka('Pengaturan', Icons.settings_rounded),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Judul game.
                Positioned(
                  top: h * 0.13,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: _muncul(
                      0.0,
                      0.45,
                      geserY: -40,
                      anak: JudulGame(ukuran: min(56.0, w * 0.13)),
                    ),
                  ),
                ),

                // Tiga tombol utama.
                Positioned(
                  left: (w - lebarTombol) / 2,
                  width: lebarTombol,
                  bottom: h * 0.085,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _muncul(
                        0.3,
                        0.7,
                        geserY: 60,
                        anak: TombolMenu(
                          teks: 'MAIN',
                          warna: Warna.tombolMain,
                          tinggi: tinggiTombol,
                          onTekan: () =>
                              _buka('Peta Nusantara', Icons.map_rounded),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _muncul(
                        0.4,
                        0.8,
                        geserY: 60,
                        anak: TombolMenu(
                          teks: 'TANPA BATAS',
                          warna: Warna.tombolTanpaBatas,
                          tinggi: tinggiTombol,
                          ikon: SaveManager.tanpaBatasTerbuka
                              ? null
                              : Icons.lock_rounded,
                          onTekan: _tekanTanpaBatas,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _muncul(
                        0.5,
                        0.9,
                        geserY: 60,
                        anak: TombolMenu(
                          teks: 'LEMARI LAYANGAN',
                          warna: Warna.tombolLemari,
                          tinggi: tinggiTombol,
                          onTekan: () =>
                              _buka('Lemari Layangan', Icons.checkroom_rounded),
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 10,
                  child: IgnorePointer(
                    child: Text(
                      'v0.1.0',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Membuat [anak] muncul pelan sambil bergeser, mengikuti
  /// potongan waktu [mulai] sampai [selesai] dari animasi masuk.
  Widget _muncul(
    double mulai,
    double selesai, {
    required double geserY,
    required Widget anak,
  }) {
    final animasi = CurvedAnimation(
      parent: _masuk,
      curve: Interval(mulai, selesai, curve: Curves.easeOutBack),
    );
    return AnimatedBuilder(
      animation: animasi,
      child: anak,
      builder: (context, anak) => Opacity(
        opacity: animasi.value.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, geserY * (1 - animasi.value)),
          child: anak,
        ),
      ),
    );
  }
}

/// Jumlah kertas warna yang dimiliki pemain.
class _JumlahKertas extends StatelessWidget {
  const _JumlahKertas({required this.jumlah});

  final int jumlah;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Kertas warna',
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 8, 16, 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.rotate(
              angle: 0.2,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: const Color(0xFFEC4899),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '$jumlah',
              style: const TextStyle(fontSize: 20, color: Warna.judul),
            ),
          ],
        ),
      ),
    );
  }
}

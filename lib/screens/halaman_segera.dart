import 'package:flutter/material.dart';

import '../tema/warna.dart';
import '../widgets/tombol_menu.dart';

/// Halaman sementara untuk menu yang belum dibuat.
/// Isinya akan diganti pada sesi praktikum berikutnya.
class HalamanSegera extends StatelessWidget {
  const HalamanSegera({super.key, required this.judul, required this.ikon});

  final String judul;
  final IconData ikon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Warna.langitAtas, Warna.langitBawah],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: TombolBulat(
                    ikon: Icons.arrow_back_rounded,
                    label: 'Kembali',
                    onTekan: () => Navigator.pop(context),
                  ),
                ),
                const Spacer(),
                Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(ikon, size: 64, color: Warna.tombolMain),
                ),
                const SizedBox(height: 24),
                Text(
                  judul,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 34, color: Warna.judul),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Halaman ini sedang dibuat\n'
                  'dan hadir pada sesi berikutnya.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.4,
                    color: Warna.teksGelap,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 260,
                  child: TombolMenu(
                    teks: 'KEMBALI',
                    warna: Warna.tombolMain,
                    onTekan: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

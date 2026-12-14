import 'package:flutter/material.dart';

import '../tema/warna.dart';

/// Judul "LAYANG NUSANTARA" dengan garis tepi putih
/// supaya tetap terbaca di atas awan.
class JudulGame extends StatelessWidget {
  const JudulGame({super.key, required this.ukuran});

  final double ukuran;

  @override
  Widget build(BuildContext context) {
    const teks = 'LAYANG\nNUSANTARA';
    final gaya = TextStyle(fontSize: ukuran, height: 1.0, letterSpacing: 1.5);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            Text(
              teks,
              textAlign: TextAlign.center,
              style: gaya.copyWith(
                foreground: Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = ukuran * 0.14
                  ..strokeJoin = StrokeJoin.round
                  ..color = Colors.white,
              ),
            ),
            Text(
              teks,
              textAlign: TextAlign.center,
              style: gaya.copyWith(color: Warna.judul),
            ),
          ],
        ),
        SizedBox(height: ukuran * 0.18),
        Text(
          'Terbang Melintas Negeri',
          style: TextStyle(
            fontSize: ukuran * 0.38,
            color: Warna.subjudul,
            letterSpacing: 0.8,
          ),
        ),
      ],
    );
  }
}

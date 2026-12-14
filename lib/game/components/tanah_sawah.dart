import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../../tema/warna.dart';

/// Bukit dan sawah di bagian bawah layar (latar Stage 1: Kampung Halaman).
/// Tiap lapisan bergeser dengan kecepatan berbeda supaya terasa ada
/// jarak dekat dan jauh (efek paralaks).
class TanahSawah extends Component with HasGameReference {
  double _geser = 0;

  /// Batas atas sawah dibanding tinggi layar.
  static const batasSawah = 0.87;

  final _catBukitJauh = Paint()..color = Warna.bukitJauh;
  final _catBukitDekat = Paint()..color = Warna.bukitDekat;
  final _catSawah = Paint()..color = Warna.sawah;
  final _catGaris = Paint()
    ..color = Warna.sawahGelap
    ..strokeWidth = 2.5;
  final _catPadi = Paint()
    ..color = Warna.sawahGelap
    ..strokeWidth = 2
    ..strokeCap = StrokeCap.round;

  @override
  void update(double dt) {
    super.update(dt);
    _geser += dt;
  }

  @override
  void render(Canvas canvas) {
    final w = game.size.x;
    final h = game.size.y;
    final atasSawah = h * batasSawah;

    _gambarBukit(
      canvas,
      atasSawah - h * 0.05,
      h * 0.03,
      w * 0.55,
      _geser * 6,
      _catBukitJauh,
    );
    _gambarBukit(
      canvas,
      atasSawah - h * 0.015,
      h * 0.018,
      w * 0.33,
      _geser * 14,
      _catBukitDekat,
    );

    // Petak sawah.
    canvas.drawRect(Rect.fromLTRB(0, atasSawah, w, h), _catSawah);
    final tinggiPetak = (h - atasSawah) / 4;
    for (var i = 1; i < 4; i++) {
      final y = atasSawah + tinggiPetak * i;
      canvas.drawLine(Offset(0, y), Offset(w, y), _catGaris);
    }

    // Rumpun padi kecil. Baris bawah bergeser lebih cepat
    // karena lebih dekat ke pemain.
    const jarak = 26.0;
    for (var baris = 0; baris < 3; baris++) {
      final y = atasSawah + tinggiPetak * (baris + 0.6);
      final laju = 24 * (1 + baris * 0.35);
      final mulai = -((_geser * laju) % jarak);
      for (
        var x = mulai + (baris.isOdd ? jarak / 2 : 0);
        x < w + jarak;
        x += jarak
      ) {
        canvas.drawLine(Offset(x, y), Offset(x - 4, y - 7), _catPadi);
        canvas.drawLine(Offset(x, y), Offset(x, y - 9), _catPadi);
        canvas.drawLine(Offset(x, y), Offset(x + 4, y - 7), _catPadi);
      }
    }
  }

  /// Bukit dibuat dari gelombang sinus yang digeser ke kiri.
  void _gambarBukit(
    Canvas canvas,
    double dasar,
    double tinggi,
    double periode,
    double geser,
    Paint cat,
  ) {
    final w = game.size.x;
    final h = game.size.y;
    final jalur = Path()..moveTo(0, h);
    for (double x = 0; x <= w + 8; x += 8) {
      final y = dasar - tinggi * sin((x + geser) / periode * 2 * pi);
      jalur.lineTo(x, y);
    }
    jalur
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(jalur, cat);
  }
}

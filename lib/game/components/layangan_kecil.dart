import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../gambar.dart';
import 'benang.dart';
import 'ekor_layangan.dart';

/// Layangan kecil di kejauhan, hanya hiasan latar.
class LayanganKecil extends PositionComponent with HasGameReference {
  LayanganKecil({
    required this.posisiRelatif,
    required this.tambatRelatif,
    required this.warnaUtama,
    required this.warnaAksen,
    this.fase = 0,
  }) : super(anchor: Anchor.center);

  final Vector2 posisiRelatif;
  final Vector2 tambatRelatif;
  final Color warnaUtama;
  final Color warnaAksen;

  /// Beda fase supaya dua layangan kecil tidak bergerak kembar.
  final double fase;

  double _waktu = 0;

  @override
  Future<void> onLoad() async {
    final tinggi = game.size.y * 0.04;
    size = Vector2(tinggi * 0.74, tinggi);
    addAll([
      Benang(
        tambatRelatif: tambatRelatif,
        tebal: 0.8,
        warna: const Color(0x8C475569),
      ),
      EkorLayangan(laju: 0.7),
    ]);
  }

  @override
  void update(double dt) {
    super.update(dt);
    _waktu += dt;
    final w = game.size.x;
    final h = game.size.y;
    position = Vector2(
      w * posisiRelatif.x + sin(_waktu * 0.6 + fase) * w * 0.02,
      h * posisiRelatif.y + sin(_waktu * 1.2 + fase) * h * 0.008,
    );
    angle = sin(_waktu * 0.9 + fase) * 0.12;
  }

  @override
  void render(Canvas canvas) {
    gambarLayangan(
      canvas,
      size.toSize(),
      warnaUtama: warnaUtama,
      warnaAksen: warnaAksen,
    );
  }
}

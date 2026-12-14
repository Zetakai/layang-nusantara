import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../gambar.dart';
import 'benang.dart';
import 'ekor_layangan.dart';

/// Layangan Wajik yang terbang sendiri di menu utama.
/// Saat menu dibuka, layangan naik dari kiri bawah ke tengah layar,
/// lalu bergoyang pelan tertiup angin.
class LayanganMenu extends PositionComponent with HasGameReference {
  LayanganMenu() : super(anchor: Anchor.center);

  /// Posisi diam layangan dibanding ukuran layar.
  static final posisiRelatif = Vector2(0.5, 0.44);
  static const durasiNaik = 1.6; // detik

  double _waktu = 0;

  // Sentakan saat layar diketuk, dibuat seperti pegas.
  double _sentak = 0;
  double _kecepatanSentak = 0;

  @override
  Future<void> onLoad() async {
    _aturUkuran();
    // Benang ditambah lebih dulu supaya tergambar di belakang ekor.
    addAll([Benang(), EkorLayangan()]);
  }

  void _aturUkuran() {
    final tinggi = (game.size.y * 0.105).clamp(60.0, 110.0);
    size.setValues(tinggi * 0.74, tinggi);
  }

  /// Dipanggil saat pemain mengetuk latar menu.
  void sentak() {
    _kecepatanSentak -= game.size.y * 0.3;
  }

  @override
  void update(double dt) {
    super.update(dt);
    _waktu += dt;
    _aturUkuran();

    // Pegas sederhana: sentakan pelan-pelan kembali ke nol.
    final percepatan = -20 * _sentak - 6 * _kecepatanSentak;
    _kecepatanSentak += percepatan * dt;
    _sentak += _kecepatanSentak * dt;

    final w = game.size.x;
    final h = game.size.y;
    final diam = Vector2(w * posisiRelatif.x, h * posisiRelatif.y);
    final goyang = Vector2(
      sin(_waktu * 0.8) * w * 0.035,
      sin(_waktu * 1.6) * h * 0.012 + _sentak,
    );

    // 0 = baru mulai naik, 1 = sudah sampai di tengah.
    final naik = Curves.easeOutCubic.transform(
      (_waktu / durasiNaik).clamp(0.0, 1.0),
    );
    final awal = Vector2(w * 0.12, h * 0.92);
    position = awal + (diam + goyang - awal) * naik;
    angle = sin(_waktu * 1.1) * 0.09 * naik - 0.5 * (1 - naik);
  }

  @override
  void render(Canvas canvas) {
    gambarLayangan(canvas, size.toSize());
  }
}

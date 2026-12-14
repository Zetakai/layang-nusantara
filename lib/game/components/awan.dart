import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../gambar.dart';

/// Awan yang bergerak pelan dari kanan ke kiri.
/// Kalau sudah keluar layar di kiri, awan muncul lagi dari kanan.
class Awan extends PositionComponent with HasGameReference {
  Awan({
    required this.lebarRelatif,
    required this.posisiRelatif,
    required this.kecepatan,
    this.kejelasan = 1,
  });

  /// Lebar awan dibanding lebar layar (0.3 = 30% lebar layar).
  final double lebarRelatif;

  /// Posisi awal dibanding ukuran layar (0..1).
  final Vector2 posisiRelatif;

  /// Kecepatan geser dalam piksel per detik.
  final double kecepatan;
  final double kejelasan;

  final _acak = Random();

  @override
  Future<void> onLoad() async {
    final lebar = game.size.x * lebarRelatif;
    size = Vector2(lebar, lebar * 0.6);
    position = Vector2(
      game.size.x * posisiRelatif.x,
      game.size.y * posisiRelatif.y,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    x -= kecepatan * dt;
    if (x + width < 0) {
      x = game.size.x + _acak.nextDouble() * 40;
    }
  }

  @override
  void render(Canvas canvas) {
    gambarAwan(canvas, size.toSize(), kejelasan: kejelasan);
  }
}

import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../../tema/warna.dart';

/// Lapisan paling belakang: langit biru bergradasi.
class LatarLangit extends Component with HasGameReference {
  final _cat = Paint();
  Vector2 _ukuranTerakhir = Vector2.zero();

  @override
  void render(Canvas canvas) {
    // Gradasi dibuat ulang hanya kalau ukuran layar berubah.
    if (_ukuranTerakhir != game.size) {
      _ukuranTerakhir = game.size.clone();
      _cat.shader = ui.Gradient.linear(
        Offset.zero,
        Offset(0, game.size.y),
        const [Warna.langitAtas, Warna.langitBawah],
      );
    }
    canvas.drawRect(Offset.zero & game.size.toSize(), _cat);
  }
}

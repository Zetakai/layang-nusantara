import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../gambar.dart';

/// Ekor layangan. Dipasang sebagai anak komponen layangan dan
/// digambar mulai dari ujung bawah layangan.
class EkorLayangan extends Component with ParentIsA<PositionComponent> {
  EkorLayangan({this.laju = 1});

  /// Kecepatan lambaian ekor. Nanti di gameplay nilainya
  /// mengikuti laju layangan.
  double laju;

  double _fase = 0;

  @override
  void update(double dt) {
    super.update(dt);
    _fase += dt * 5 * laju;
  }

  @override
  void render(Canvas canvas) {
    final ukuran = parent.size;
    final ujungBawah = Offset(ukuran.x / 2, ukuran.y);

    // Ekor selalu menggantung ke bawah walaupun layangan miring,
    // jadi kemiringan layangan dibatalkan sebagian.
    canvas.save();
    canvas.translate(ujungBawah.dx, ujungBawah.dy);
    canvas.rotate(-parent.angle * 0.7);
    gambarEkor(
      canvas,
      Offset.zero,
      panjang: ukuran.y * 1.4,
      fase: _fase,
      ayunan: ukuran.x * 0.22,
      tebal: ukuran.x * 0.035,
    );
    canvas.restore();
  }
}

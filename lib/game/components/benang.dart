import 'package:flame/components.dart';
import 'package:flutter/material.dart';

import '../../tema/warna.dart';

/// Benang dari ujung bawah layangan ke titik tambat di darat.
/// Titik tambat bawaan ada di sudut kiri bawah layar, sesuai rancangan.
class Benang extends Component
    with ParentIsA<PositionComponent>, HasGameReference {
  Benang({this.tambatRelatif, this.tebal = 1.5, Color warna = Warna.benang})
    : _cat = Paint()
        ..color = warna
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

  /// Titik tambat dibanding ukuran layar. Kosong berarti (0, 1),
  /// yaitu sudut kiri bawah.
  final Vector2? tambatRelatif;
  final double tebal;
  final Paint _cat;

  @override
  void render(Canvas canvas) {
    final relatif = tambatRelatif ?? Vector2(0, 1);
    final tambat = Vector2(game.size.x * relatif.x, game.size.y * relatif.y);
    final ujungLokal = Vector2(parent.size.x / 2, parent.size.y);
    final ujung = parent.absolutePositionOf(ujungLokal);

    // Benang dibuat sedikit melengkung ke bawah seperti benang asli.
    final tengah = (ujung + tambat) / 2;
    final lengkung = tengah + Vector2(0, ujung.distanceTo(tambat) * 0.1);

    // Ubah semua titik ke koordinat lokal layangan (layangan bisa miring).
    final a = ujungLokal.toOffset();
    final b = parent.absoluteToLocal(lengkung).toOffset();
    final c = parent.absoluteToLocal(tambat).toOffset();

    _cat.strokeWidth = tebal;
    canvas.drawPath(
      Path()
        ..moveTo(a.dx, a.dy)
        ..quadraticBezierTo(b.dx, b.dy, c.dx, c.dy),
      _cat,
    );
  }
}

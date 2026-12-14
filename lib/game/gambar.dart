import 'dart:math';
import 'dart:ui';

import '../tema/warna.dart';

// Fungsi gambar di file ini dipakai oleh komponen Flame (menu utama)
// dan oleh CustomPainter Flutter (splash screen), jadi bentuknya sama.

/// Menggambar layangan bentuk wajik di dalam kotak [ukuran].
void gambarLayangan(
  Canvas canvas,
  Size ukuran, {
  Color warnaUtama = Warna.layanganMerah,
  Color warnaAksen = Warna.layanganKuning,
  Color warnaGaris = Warna.layanganGaris,
}) {
  final w = ukuran.width;
  final h = ukuran.height;

  // Empat titik sudut wajik. Titik kiri dan kanan agak ke atas
  // supaya mirip layangan asli.
  final atas = Offset(w / 2, 0);
  final kanan = Offset(w, h * 0.38);
  final bawah = Offset(w / 2, h);
  final kiri = Offset(0, h * 0.38);
  final tengah = Offset(w / 2, h * 0.38);

  Path segitiga(Offset a, Offset b, Offset c) => Path()
    ..moveTo(a.dx, a.dy)
    ..lineTo(b.dx, b.dy)
    ..lineTo(c.dx, c.dy)
    ..close();

  // Kertas layangan dibagi empat bagian dengan warna berbeda.
  final gelap = Color.lerp(warnaUtama, const Color(0xFF000000), 0.15)!;
  canvas.drawPath(segitiga(atas, tengah, kiri), Paint()..color = warnaUtama);
  canvas.drawPath(segitiga(atas, kanan, tengah), Paint()..color = warnaAksen);
  canvas.drawPath(segitiga(kiri, tengah, bawah), Paint()..color = warnaUtama);
  canvas.drawPath(segitiga(tengah, kanan, bawah), Paint()..color = gelap);

  // Garis tepi kertas.
  final tepi = Path()
    ..moveTo(atas.dx, atas.dy)
    ..lineTo(kanan.dx, kanan.dy)
    ..lineTo(bawah.dx, bawah.dy)
    ..lineTo(kiri.dx, kiri.dy)
    ..close();
  canvas.drawPath(
    tepi,
    Paint()
      ..color = warnaGaris
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.035
      ..strokeJoin = StrokeJoin.round,
  );

  // Rangka bambu: satu tegak, satu melintang.
  final rangka = Paint()
    ..color = warnaGaris
    ..strokeWidth = w * 0.025
    ..strokeCap = StrokeCap.round;
  canvas.drawLine(atas, bawah, rangka);
  canvas.drawLine(kiri, kanan, rangka);
}

/// Menggambar ekor layangan yang melambai, mulai dari titik [awal]
/// lalu turun ke bawah. [fase] diubah tiap frame supaya ekor bergerak.
void gambarEkor(
  Canvas canvas,
  Offset awal, {
  required double panjang,
  required double fase,
  double ayunan = 10,
  double tebal = 2,
}) {
  const jumlahTitik = 14;
  final titik = <Offset>[];
  for (var i = 0; i <= jumlahTitik; i++) {
    final p = i / jumlahTitik;
    // Makin ke ujung, ayunan makin lebar.
    titik.add(awal + Offset(sin(fase - i * 0.7) * ayunan * p, panjang * p));
  }

  final jalur = Path()..moveTo(titik.first.dx, titik.first.dy);
  for (final t in titik.skip(1)) {
    jalur.lineTo(t.dx, t.dy);
  }
  canvas.drawPath(
    jalur,
    Paint()
      ..color = Warna.layanganGaris
      ..style = PaintingStyle.stroke
      ..strokeWidth = tebal
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round,
  );

  // Pita kecil di sepanjang ekor, warnanya selang-seling.
  for (var i = 3; i <= jumlahTitik; i += 3) {
    final t = titik[i];
    final r = tebal * 2.4;
    final warna = (i ~/ 3).isEven ? Warna.layanganMerah : Warna.layanganKuning;
    final pita = Path()
      ..moveTo(t.dx, t.dy)
      ..lineTo(t.dx - r * 1.6, t.dy - r)
      ..lineTo(t.dx - r * 1.6, t.dy + r)
      ..close()
      ..moveTo(t.dx, t.dy)
      ..lineTo(t.dx + r * 1.6, t.dy - r)
      ..lineTo(t.dx + r * 1.6, t.dy + r)
      ..close();
    canvas.drawPath(pita, Paint()..color = warna);
  }
}

/// Menggambar awan putih dari beberapa lingkaran di dalam kotak [ukuran].
void gambarAwan(Canvas canvas, Size ukuran, {double kejelasan = 1}) {
  final w = ukuran.width;
  final h = ukuran.height;
  final putih = Paint()..color = const Color(0xFFFFFFFF);

  // Digambar di layer terpisah supaya bagian lingkaran yang
  // bertumpuk tidak terlihat lebih tebal saat awan agak transparan.
  canvas.saveLayer(
    Rect.fromLTWH(-w * 0.1, -h * 0.2, w * 1.2, h * 1.4),
    Paint()..color = Color.fromRGBO(255, 255, 255, kejelasan),
  );
  canvas.drawCircle(Offset(w * 0.28, h * 0.62), w * 0.2, putih);
  canvas.drawCircle(Offset(w * 0.52, h * 0.45), w * 0.25, putih);
  canvas.drawCircle(Offset(w * 0.76, h * 0.64), w * 0.18, putih);
  canvas.drawRRect(
    RRect.fromLTRBR(
      w * 0.1,
      h * 0.6,
      w * 0.92,
      h * 0.96,
      Radius.circular(h * 0.2),
    ),
    putih,
  );
  canvas.restore();
}

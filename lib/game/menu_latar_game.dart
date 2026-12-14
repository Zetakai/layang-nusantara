import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import '../tema/warna.dart';
import 'components/awan.dart';
import 'components/latar_langit.dart';
import 'components/layangan_kecil.dart';
import 'components/layangan_menu.dart';
import 'components/tanah_sawah.dart';

/// Game Flame kecil yang menjadi latar bergerak di menu utama.
///
/// Urutan add() menentukan urutan gambar: yang pertama ditambah
/// digambar paling belakang (langit), yang terakhir paling depan.
class MenuLatarGame extends FlameGame with TapCallbacks {
  late final LayanganMenu layangan;

  @override
  Color backgroundColor() => Warna.langitBawah;

  @override
  Future<void> onLoad() async {
    layangan = LayanganMenu();
    addAll([
      LatarLangit(),
      Awan(
        lebarRelatif: 0.38,
        posisiRelatif: Vector2(0.04, 0.08),
        kecepatan: 10,
      ),
      Awan(
        lebarRelatif: 0.26,
        posisiRelatif: Vector2(0.7, 0.2),
        kecepatan: 16,
        kejelasan: 0.9,
      ),
      Awan(
        lebarRelatif: 0.2,
        posisiRelatif: Vector2(0.4, 0.34),
        kecepatan: 7,
        kejelasan: 0.7,
      ),
      Awan(
        lebarRelatif: 0.3,
        posisiRelatif: Vector2(1.05, 0.52),
        kecepatan: 12,
        kejelasan: 0.85,
      ),
      LayanganKecil(
        posisiRelatif: Vector2(0.88, 0.4),
        tambatRelatif: Vector2(1.1, 0.95),
        warnaUtama: Warna.tombolTanpaBatas,
        warnaAksen: Colors.white,
      ),
      LayanganKecil(
        posisiRelatif: Vector2(0.12, 0.34),
        tambatRelatif: Vector2(-0.1, 0.9),
        warnaUtama: Warna.tombolLemari,
        warnaAksen: Warna.langitAtas,
        fase: 2,
      ),
      TanahSawah(),
      layangan,
    ]);
  }

  @override
  void onTapDown(TapDownEvent event) {
    // Ketuk latar = tarik benang, layangan menyentak naik sebentar.
    layangan.sentak();
  }
}

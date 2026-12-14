import 'package:shared_preferences/shared_preferences.dart';

/// Menyimpan progres pemain di perangkat (tanpa internet).
/// Data dimuat sekali saat splash screen tampil.
class SaveManager {
  SaveManager._();

  static SharedPreferences? _data;

  static Future<void> muat() async {
    _data ??= await SharedPreferences.getInstance();
  }

  /// Jumlah kertas warna untuk membuka layangan di Lemari Layangan.
  static int get kertasWarna => _data?.getInt('kertas_warna') ?? 0;

  /// Nomor stage terakhir yang sudah selesai (0 = belum ada).
  static int get stageSelesai => _data?.getInt('stage_selesai') ?? 0;

  /// Mode Tanpa Batas terbuka setelah Stage 1 selesai.
  static bool get tanpaBatasTerbuka => stageSelesai >= 1;
}

# Layang Nusantara: Terbang Melintas Negeri

Game arcade 2D tap-to-fly untuk Android, dibuat dengan Flutter dan Flame. Pemain menerbangkan layangan tradisional melewati rintangan di lima daerah Indonesia sambil menjaga tegangan benang supaya tidak putus. Di akhir setiap stage ada kartu Info Nusantara tentang layangan khas daerah itu dan kuis dua soal.

Tugas kelompok mata kuliah IF140 Pemrograman Game Mobile, Program Studi Informatika, Institut Teknologi Tangerang Selatan. Anggota kelompok: Muhammad Farid Zaki dan Galih Sukristyan Saputra.

<p>
  <img src="docs/splash_screen.png" width="240" alt="Splash screen">
  <img src="docs/menu_utama.png" width="240" alt="Menu utama">
  <img src="docs/tanpa_batas_terkunci.png" width="240" alt="Mode Tanpa Batas masih terkunci">
</p>

## Progres

| Sesi | Halaman | Status |
|------|---------|--------|
| 10 | Splash Screen, Main Menu | Selesai |
| Berikutnya | Peta Nusantara, Gameplay, Info Nusantara & Kuis, Lemari Layangan, Pengaturan, Lencana | Belum |

### Sesi 10

Splash screen menampilkan layangan yang muncul dengan animasi, judul game, dan bar memuat. Selama animasi berjalan, progres pemain dibaca dari penyimpanan lokal (`shared_preferences`). Setelah keduanya selesai, layar berpindah ke menu utama dengan efek pudar.

Latar menu utama adalah game Flame (`MenuLatarGame`). Langit, awan, bukit, sawah, dan layangan masing-masing dibuat sebagai komponen dengan `onLoad()`, `update(dt)`, dan `render(canvas)` sendiri. Bukit dan sawah bergeser dengan kecepatan berbeda sehingga terlihat berlapis. Layangan Wajik naik dari kiri bawah lalu bergoyang, lengkap dengan ekor dan benang ke sudut kiri bawah layar. Mengetuk latar membuat layangan menyentak naik, sama seperti menarik benang di gameplay nanti.

Di atas latar itu ada judul, tombol MAIN, TANPA BATAS, dan LEMARI LAYANGAN, ikon lencana dan pengaturan, serta jumlah kertas warna. Mode Tanpa Batas tetap terkunci sampai Stage 1 selesai, sesuai rancangan di proposal. Tombol kembali Android menanyakan konfirmasi sebelum keluar. Halaman yang dibuka dari menu masih halaman sementara, dan game latar dijeda (`pauseEngine()`) selama halaman itu terbuka.

Semua gambar masih digambar langsung dengan `Canvas`. Sprite pixel art menyusul.

## Struktur proyek

Susunan folder mengikuti rencana struktur proyek di proposal (subbab 4.3).

```
lib/
├── main.dart                   layar penuh, portrait, runApp()
├── game/
│   ├── menu_latar_game.dart    FlameGame untuk latar menu utama
│   ├── gambar.dart             fungsi gambar layangan, ekor, dan awan
│   └── components/
│       ├── latar_langit.dart
│       ├── awan.dart
│       ├── tanah_sawah.dart
│       ├── layangan_menu.dart
│       ├── layangan_kecil.dart
│       ├── ekor_layangan.dart
│       └── benang.dart
├── screens/                    splash_screen, menu_utama, halaman_segera
├── widgets/                    tombol_menu, judul_game
├── services/                   save_manager
└── tema/                       warna
```

## Menjalankan

Butuh Flutter 3.41 (Dart 3.11) dan emulator atau ponsel Android 8.0 ke atas.

```
flutter pub get
flutter run
```

Menjalankan tes dan membuat APK:

```
flutter test
flutter build apk --release
```

## Catatan

Mekanika dasar diambil dari genre tap-to-fly. Game ini tidak memakai nama, karakter, gambar, maupun suara dari game lain.

Font Lilita One memakai SIL Open Font License 1.1 (`assets/fonts/OFL-LilitaOne.txt`).

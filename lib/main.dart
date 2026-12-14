import 'package:flame/flame.dart';
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'tema/warna.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Layar penuh dan dikunci tegak (portrait), sesuai rancangan.
  await Flame.device.fullScreen();
  await Flame.device.setPortrait();
  runApp(const LayangApp());
}

class LayangApp extends StatelessWidget {
  const LayangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Layang Nusantara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Warna.tombolMain,
        fontFamily: 'LilitaOne',
      ),
      home: const SplashScreen(),
    );
  }
}

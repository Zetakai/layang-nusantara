import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:layang_nusantara/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Splash screen tampil lalu pindah ke menu utama', (tester) async {
    SharedPreferences.setMockInitialValues({});
    // Ukuran layar ponsel portrait (1080 x 2400).
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const LayangApp());

    // Splash screen.
    expect(find.text('Terbang Melintas Negeri'), findsOneWidget);
    expect(find.text('MAIN'), findsNothing);

    // Tunggu animasi pembuka dan transisi selesai.
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 2));

    // Menu utama.
    expect(find.text('MAIN'), findsOneWidget);
    expect(find.text('TANPA BATAS'), findsOneWidget);
    expect(find.text('LEMARI LAYANGAN'), findsOneWidget);
    expect(find.byIcon(Icons.lock_rounded), findsOneWidget);

    // Tanpa Batas masih terkunci sebelum Stage 1 selesai.
    await tester.tap(find.text('TANPA BATAS'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(
      find.text('Mode Tanpa Batas terbuka setelah Stage 1 selesai.'),
      findsOneWidget,
    );
  });
}

import 'package:flutter/material.dart';

/// Tombol besar ala game: ada bayangan tebal di bawah,
/// dan tombol turun sedikit saat ditekan.
class TombolMenu extends StatefulWidget {
  const TombolMenu({
    super.key,
    required this.teks,
    required this.warna,
    required this.onTekan,
    this.ikon,
    this.tinggi = 62,
  });

  final String teks;
  final Color warna;
  final VoidCallback onTekan;
  final IconData? ikon;
  final double tinggi;

  @override
  State<TombolMenu> createState() => _TombolMenuState();
}

class _TombolMenuState extends State<TombolMenu> {
  static const _tebalBayangan = 6.0;
  bool _ditekan = false;

  @override
  Widget build(BuildContext context) {
    final warnaBayangan = Color.lerp(widget.warna, Colors.black, 0.3)!;
    final radius = BorderRadius.circular(widget.tinggi * 0.32);

    return Semantics(
      button: true,
      label: widget.teks,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _ditekan = true),
        onTapCancel: () => setState(() => _ditekan = false),
        onTapUp: (_) {
          setState(() => _ditekan = false);
          widget.onTekan();
        },
        child: SizedBox(
          height: widget.tinggi + _tebalBayangan,
          child: Stack(
            children: [
              // Bayangan di bawah tombol.
              Positioned.fill(
                top: _tebalBayangan,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: warnaBayangan,
                    borderRadius: radius,
                  ),
                ),
              ),
              // Muka tombol. Saat ditekan, turun menutupi bayangan.
              AnimatedPositioned(
                duration: const Duration(milliseconds: 70),
                left: 0,
                right: 0,
                top: _ditekan ? _tebalBayangan : 0,
                height: widget.tinggi,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: widget.warna,
                    borderRadius: radius,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.35),
                      width: 2,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    // Teks diperkecil otomatis kalau tidak muat.
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.ikon != null) ...[
                            Icon(widget.ikon, color: Colors.white, size: 22),
                            const SizedBox(width: 8),
                          ],
                          Text(
                            widget.teks,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: widget.tinggi * 0.38,
                              letterSpacing: 1,
                              shadows: [
                                Shadow(
                                  color: warnaBayangan,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tombol bulat kecil untuk pojok atas (pengaturan, lencana).
class TombolBulat extends StatelessWidget {
  const TombolBulat({
    super.key,
    required this.ikon,
    required this.label,
    required this.onTekan,
  });

  final IconData ikon;
  final String label;
  final VoidCallback onTekan;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: Material(
        color: Colors.white.withValues(alpha: 0.85),
        shape: const CircleBorder(),
        elevation: 2,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTekan,
          child: SizedBox(
            width: 52,
            height: 52,
            child: Icon(ikon, color: const Color(0xFF1E3A8A), size: 28),
          ),
        ),
      ),
    );
  }
}

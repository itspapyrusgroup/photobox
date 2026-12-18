import 'dart:math' show min;

import 'package:flutter/material.dart';

/// Tombol "X" bulat di pojok kanan atas slot foto pada layout untuk mengeluarkan foto dari slot tanpa drag-and-drop.
/// Ukuran mengikuti ukuran slot (kanvas ditampilkan diperkecil lewat FittedBox, jadi ukuran tetap dalam px template akan
/// tampak sangat kecil); area sentuhnya dibuat lebih besar dari lingkaran yang terlihat.
class SlotRemoveButton extends StatelessWidget {
  const SlotRemoveButton({
    super.key,
    required this.slotWidth,
    required this.slotHeight,
    required this.onPressed,
  });

  final double slotWidth;
  final double slotHeight;
  final VoidCallback onPressed;

  /// Diameter lingkaran: 22% sisi terpendek slot, dibatasi 36..120.
  static double diameterFor(double slotWidth, double slotHeight) =>
      (min(slotWidth, slotHeight) * 0.22).clamp(36.0, 120.0).toDouble();

  @override
  Widget build(BuildContext context) {
    final d = diameterFor(slotWidth, slotHeight);
    return Positioned(
      top: 0,
      right: 0,
      child: GestureDetector(
        key: const ValueKey('slot-remove-button'),
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: Padding(
          padding: EdgeInsets.all(d * 0.2), // perluas area sentuh
          child: Container(
            width: d,
            height: d,
            decoration: BoxDecoration(
              color: const Color(0xFFE5484D),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: d * 0.06),
              boxShadow: const [
                BoxShadow(color: Color(0x55000000), blurRadius: 6),
              ],
            ),
            child: Icon(Icons.close, color: Colors.white, size: d * 0.62),
          ),
        ),
      ),
    );
  }
}

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhotoCard extends StatelessWidget {
  const PhotoCard({
    super.key,
    required this.imageBytes,
    this.onTap,
    this.isUsed = false,
    this.height,
  });

  final Uint8List imageBytes;

  /// Tinggi foto; bawaan 160.h. Halaman edit gabungan mengisinya setinggi ruang yang tersedia.
  final double? height;
  final VoidCallback? onTap;

  /// Foto ini sudah ditempatkan di salah satu layout: tampilkan tanda centang.
  final bool isUsed;

  @override
  Widget build(BuildContext context) {
    final photoHeight = height ?? 160.h;
    // Decode dibatasi (2x tinggi tampil) agar memori tab tidak penuh oleh foto resolusi penuh.
    final cacheHeight = (photoHeight * 2).round();

    return LongPressDraggable<Uint8List>(
      data: imageBytes,
      feedback: Image.memory(
        imageBytes,
        height: photoHeight,
        cacheHeight: cacheHeight,
        fit: BoxFit.contain,
      ),
      childWhenDragging: Opacity(
        opacity: .2,
        child: Image.memory(
          imageBytes,
          height: photoHeight,
          cacheHeight: cacheHeight,
          fit: BoxFit.contain,
        ),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          children: [
            Opacity(
              opacity: isUsed ? .55 : 1,
              child: Image.memory(
                imageBytes,
                height: photoHeight,
                cacheHeight: cacheHeight,
                fit: BoxFit.contain,
              ),
            ),
            if (isUsed)
              Positioned(
                top: 8.h,
                right: 8.h,
                child: Container(
                  key: const ValueKey('photo-used-check'),
                  padding: EdgeInsets.all(4.h),
                  decoration: const BoxDecoration(
                    color: Color(0xFF2E9E5B),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, color: Colors.white, size: 22.h),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

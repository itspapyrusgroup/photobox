import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhotoCard extends StatelessWidget {
  const PhotoCard({
    super.key,
    required this.imageBytes,
    this.onTap,
    this.isUsed = false,
  });

  final Uint8List imageBytes;
  final VoidCallback? onTap;

  /// Foto ini sudah ditempatkan di salah satu layout: tampilkan tanda centang.
  final bool isUsed;

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable<Uint8List>(
      data: imageBytes,
      feedback: Image.memory(
        imageBytes,
        height: 160.h,
        fit: BoxFit.contain,
      ),
      childWhenDragging: Opacity(
        opacity: .2,
        child: Image.memory(
          imageBytes,
          height: 160.h,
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
                height: 160.h,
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

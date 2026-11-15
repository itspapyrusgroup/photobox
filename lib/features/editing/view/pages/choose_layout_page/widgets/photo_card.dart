import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhotoCard extends StatelessWidget {
  const PhotoCard({
    super.key,
    required this.imageBytes,
    this.onTap,
  });

  final Uint8List imageBytes;
  final VoidCallback? onTap;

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
        child: Image.memory(
          imageBytes,
          height: 160.h,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

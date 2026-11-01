import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilteredPhotoCard extends StatelessWidget {
  const FilteredPhotoCard({
    super.key,
    required this.imageBytes,
  });

  final Uint8List imageBytes;

  @override
  Widget build(BuildContext context) {
    return Image.memory(
      imageBytes,
      cacheHeight: 471.h.toInt(),
      fit: BoxFit.cover,
    );
  }
}

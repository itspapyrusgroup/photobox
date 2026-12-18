import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';

const _animationDuration = Duration(milliseconds: 120);

/// Foto di halaman Pilih Foto (konsep "Studio Kertas"): foto tetap terlihat jelas, yang dipilih diberi bingkai tinta
/// dan nomor urut (= urutan di layout); yang belum dipilih menampilkan lingkaran kosong sebagai petunjuk sentuh.
class Photo extends StatelessWidget {
  const Photo({
    super.key,
    required this.photoBytes,
    this.isSelected = false,
    this.order,
    this.semiTransparent = false,
  });

  final Uint8List photoBytes;
  final bool isSelected;
  final int? order;
  final bool semiTransparent;

  @override
  Widget build(BuildContext context) {
    final badgeSize = 48.h;

    return Semantics(
      button: true,
      selected: isSelected,
      label: isSelected ? 'Foto pilihan ke-$order' : 'Foto, belum dipilih',
      child: AnimatedOpacity(
        duration: _animationDuration,
        opacity: semiTransparent ? 0.4 : 1,
        child: AnimatedContainer(
          duration: _animationDuration,
          padding: EdgeInsets.all(isSelected ? 6.h : 0),
          decoration: BoxDecoration(
            border: Border.all(
              color: isSelected ? StudioColors.ink : StudioColors.line,
              width: isSelected ? 4.h : 1.5,
            ),
          ),
          child: Stack(
            children: [
              Image.memory(
                photoBytes,
                height: 372.h,
                cacheHeight: 384.h.toInt(),
                fit: BoxFit.contain,
              ),
              Positioned(
                left: 12.h,
                top: 12.h,
                child: AnimatedContainer(
                  duration: _animationDuration,
                  width: badgeSize,
                  height: badgeSize,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? StudioColors.ink
                        : StudioColors.ink.withValues(alpha: 0.25),
                    border: Border.all(color: StudioColors.paper, width: 3.h),
                  ),
                  child: order == null
                      ? null
                      : Text(
                          '$order',
                          style: TextStyle(
                            color: StudioColors.paper,
                            fontSize: 24.h,
                            fontWeight: FontWeight.w800,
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

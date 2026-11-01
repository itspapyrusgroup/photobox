import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

const _animationDuration = Duration(milliseconds: 100);
const _selectedColor = MyColors.lightWisteria;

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
    return AnimatedOpacity(
      duration: _animationDuration,
      opacity: semiTransparent ? 0.4 : 1,
      child: AnimatedContainer(
        duration: _animationDuration,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? _selectedColor : Colors.transparent,
            width: 3.0.h,
            strokeAlign: BorderSide.strokeAlignOutside,
          ),
          boxShadow: boxShadow,
        ),
        child: Stack(
          children: [
            Image.memory(
              photoBytes,
              height: 384.h,
              cacheHeight: 384.h.toInt(),
              fit: BoxFit.contain,
            ),
            Positioned.fill(
              child: AnimatedContainer(
                duration: _animationDuration,
                color: _selectedColor.withValues(alpha: isSelected ? .6 : 0),
              ),
            ),
            if (order != null)
              Positioned.fill(
                child: Center(
                  child: Text(
                    '$order',
                    style: TextStyle(
                      color: MyColors.white,
                      fontSize: 64.h,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

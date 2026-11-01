import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';

class CameraTimer extends StatelessWidget {
  const CameraTimer({
    super.key,
    required this.seconds,
  });

  final int seconds;

  @override
  Widget build(BuildContext context) {
    return Text(
      '$seconds',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: MyColors.white.withValues(alpha: .6),
        fontFeatures: [const FontFeature.tabularFigures()],
        fontSize: 384.h,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

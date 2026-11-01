import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';

class PreviewTimer extends StatelessWidget {
  const PreviewTimer({
    super.key,
    required this.seconds,
    this.fontSize,
  });

  final int seconds;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      '$seconds',
      style: TextStyle(
        color: MyColors.lightWisteria,
        fontFeatures: [const FontFeature.tabularFigures()],
        fontSize: fontSize ?? 384.h,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

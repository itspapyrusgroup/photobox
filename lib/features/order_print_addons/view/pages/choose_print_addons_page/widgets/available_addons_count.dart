import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

class AvailableAddonsCount extends StatelessWidget {
  const AvailableAddonsCount({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Plenty of add-ons available for you',
      style: TextStyle(
        color: MyColors.oldLavender,
        fontSize: 24.h,
        fontWeight: FontWeight.w400,
        height: 35 / 24,
        shadows: textShadow,
      ),
    );
  }
}

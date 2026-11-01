import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

class Subheadline extends StatelessWidget {
  const Subheadline({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Have fun, work quickly and effortlessly—bring your memories to life with endless creative possibilities!',
      style: TextStyle(
        color: MyColors.oldLavender,
        fontWeight: FontWeight.w300,
        fontSize: 24.h,
        shadows: textShadow,
      ),
    );
  }
}

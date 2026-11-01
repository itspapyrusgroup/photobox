import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

class Instruction extends StatelessWidget {
  const Instruction({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Choose the store, enter Authentication Code and Start the Beautiful day!',
      style: TextStyle(
        color: MyColors.oldLavender,
        fontWeight: FontWeight.w300,
        fontSize: 24.h,
        shadows: textShadow,
      ),
    );
  }
}

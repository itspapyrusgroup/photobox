import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

class AddonsTitle extends StatelessWidget {
  const AddonsTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Add-Ons',
      style: TextStyle(
        color: const Color(0xFFf48395),
        fontSize: 64.h,
        fontWeight: FontWeight.w700,
        shadows: textShadow,
      ),
    );
  }
}

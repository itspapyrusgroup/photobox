import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

class Headline extends StatelessWidget {
  const Headline({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      style: TextStyle(
        fontSize: 48.h,
        fontWeight: FontWeight.w700,
        height: 72 / 48,
        shadows: textShadow,
      ),
      textAlign: TextAlign.center,
      const TextSpan(
        children: [
          TextSpan(
            text: 'Choose ',
            style: TextStyle(color: Color(0xFFf48395)),
          ),
          TextSpan(
            text: 'Package',
            style: TextStyle(color: Color(0xFF46A0DF)),
          ),
        ],
      ),
    );
  }
}

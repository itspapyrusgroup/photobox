import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

class PreviewText extends StatelessWidget {
  const PreviewText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      style: TextStyle(
        fontSize: 96.h,
        fontWeight: FontWeight.w700,
        height: 90 / 96,
        shadows: textShadow,
      ),
      const TextSpan(
        children: [
          TextSpan(
            text: 'PRE\n',
            style: TextStyle(color: Color(0xFF46A0DF)),
          ),
          TextSpan(
            text: 'VIEW',
            style: TextStyle(color: Color(0xFFf48395)),
          ),
        ],
      ),
    );
  }
}

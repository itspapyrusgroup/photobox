import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

class Headline extends StatelessWidget {
  const Headline({super.key});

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
            text: 'Selfie. ',
            style: TextStyle(color: Color(0xFFf48395)),
          ),
          TextSpan(
            text: 'Edit.\n',
            style: TextStyle(color: Color(0xFFBA94DD)),
          ),
          TextSpan(
            text: 'Publish.',
            style: TextStyle(color: Color(0xFF46A0DF)),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

class Headline extends StatelessWidget {
  const Headline({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 64.h,
        fontWeight: FontWeight.w700,
        shadows: textShadow,
      ),
      const TextSpan(
        children: [
          TextSpan(
            text: 'Capture ',
            style: TextStyle(color: Color(0xFFf48395)),
          ),
          TextSpan(
            text: 'The Memories\n',
            style: TextStyle(color: Color(0xFFBA94DD)),
          ),
          TextSpan(
            text: 'of Your Days',
            style: TextStyle(color: Color(0xFF46A0DF)),
          ),
        ],
      ),
    );
  }
}

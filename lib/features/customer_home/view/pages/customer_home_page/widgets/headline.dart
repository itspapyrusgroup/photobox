import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/features/customer_home/model/home_theme.dart';

class Headline extends StatelessWidget {
  const Headline({super.key, required this.theme});

  final HomeTheme theme;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      style: TextStyle(
        fontSize: 96.h,
        fontWeight: FontWeight.w700,
        height: 90 / 96,
        shadows: textShadow,
      ),
      TextSpan(
        children: [
          TextSpan(
            text: 'Selfie. ',
            style: TextStyle(color: theme.headlineSelfie),
          ),
          TextSpan(
            text: 'Edit.\n',
            style: TextStyle(color: theme.headlineEdit),
          ),
          TextSpan(
            text: 'Publish.',
            style: TextStyle(color: theme.headlinePublish),
          ),
        ],
      ),
    );
  }
}

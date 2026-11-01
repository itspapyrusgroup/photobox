import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';

class VerticalSlidingImage extends StatelessWidget {
  const VerticalSlidingImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      ImageAssets.verticalImages,
      width: 600.h,
      height: 2480.h,
      fit: BoxFit.cover,
      alignment: Alignment.topCenter,
    );
  }
}

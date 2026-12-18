import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';

/// Kolase foto di sisi kanan layar awal booth, bergeser perlahan naik-turun agar layar terasa hidup.
class VerticalSlidingImage extends StatelessWidget {
  const VerticalSlidingImage({super.key});

  @override
  Widget build(BuildContext context) {
    return SlowPanImage(
      image: const AssetImage(ImageAssets.verticalImages),
      width: 600.h,
      imageHeight: 2480.h,
    );
  }
}

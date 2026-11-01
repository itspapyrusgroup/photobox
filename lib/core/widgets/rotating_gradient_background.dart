import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';

class RotatingGradientBackground extends StatelessWidget {
  const RotatingGradientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    // final image1 = SvgPicture.asset(
    //   SvgAssets.gradientBackground,
    //   alignment: Alignment.center,
    //   fit: BoxFit.cover,
    // );
    final image2 = Image.asset(
      ImageAssets.gradientBackground,
      alignment: Alignment.center,
      fit: BoxFit.cover,
    );

    return ColoredBox(
      color: MyColors.white,
      child: ClipRRect(
        clipBehavior: Clip.hardEdge,
        child: Transform.scale(scale: 2.3, child: image2)
            .animate(
              onPlay: (controller) => controller.repeat(),
            )
            .rotate(
              alignment: Alignment.center,
              duration: const Duration(seconds: 16),
            ),
      ),
    );
  }
}

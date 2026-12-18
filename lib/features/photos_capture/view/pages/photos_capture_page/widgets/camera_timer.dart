import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';

/// Hitung mundur sebelum memotret: angka serif besar di dalam lingkaran (terbaca dari 1-2 meter).
class CameraTimer extends StatelessWidget {
  const CameraTimer({
    super.key,
    required this.seconds,
  });

  final int seconds;

  @override
  Widget build(BuildContext context) {
    final size = 300.h;

    return Semantics(
      liveRegion: true,
      label: 'Foto diambil dalam $seconds detik',
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: StudioColors.paper.withValues(alpha: 0.16),
          border: Border.all(color: StudioColors.paper, width: 8.h),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, animation) => ScaleTransition(
            scale: Tween(begin: 1.4, end: 1.0).animate(animation),
            child: FadeTransition(opacity: animation, child: child),
          ),
          child: Text(
            '$seconds',
            key: ValueKey(seconds),
            textAlign: TextAlign.center,
            style: StudioText.display(200.h, color: StudioColors.paper)
                .copyWith(height: 1.0),
          ),
        ),
      ),
    );
  }
}

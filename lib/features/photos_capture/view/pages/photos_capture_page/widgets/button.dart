import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

/// Tombol besar di dialog pratinjau booth. [filled] = tombol utama (tinta hitam), selain itu bergaris.
class Button extends StatelessWidget {
  const Button({
    super.key,
    this.onPressed,
    required this.title,
    this.color = StudioColors.ink,
    this.filled = false,
  });

  final VoidCallback? onPressed;
  final String title;
  final Color color;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 26).h,
        decoration: BoxDecoration(
          color: filled ? color : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: color, width: 2.h),
        ),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: filled ? StudioColors.paper : color,
              fontSize: 22.h,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

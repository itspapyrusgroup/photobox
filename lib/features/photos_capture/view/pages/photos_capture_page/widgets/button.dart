import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

class Button extends StatelessWidget {
  const Button({
    super.key,
    this.onPressed,
    required this.title,
    this.color = MyColors.mineSharft,
  });

  final VoidCallback? onPressed;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 28).h,
        decoration: BoxDecoration(border: Border.all(color: color, width: 2.h)),
        child: Center(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color,
              fontSize: 18.h,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

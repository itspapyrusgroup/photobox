import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.buttonTitle,
    this.onButtonPressed,
  });

  final String title;
  final String? buttonTitle;
  final VoidCallback? onButtonPressed;

  @override
  Widget build(BuildContext context) {
    final titleWidget = Text(
      title,
      style: TextStyle(
        color: MyColors.mineSharft,
        fontSize: 24.h,
        fontWeight: FontWeight.w500,
      ),
    );

    if (buttonTitle == null) return titleWidget;

    return Row(
      spacing: 15.h,
      children: [
        Expanded(child: titleWidget),
        Pressable(
          onTap: onButtonPressed,
          slop: const EdgeInsets.all(15).h,
          child: Row(
            spacing: 10.h,
            children: [
              Text(
                buttonTitle!,
                style: TextStyle(
                  color: const Color(0xFF5F5F5F),
                  fontSize: 18.h,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: const Color(0xFF5F5F5F),
                size: 28.h,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

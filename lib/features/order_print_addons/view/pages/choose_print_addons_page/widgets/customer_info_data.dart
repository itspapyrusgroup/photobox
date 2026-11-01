import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';

class CustomerInfoData extends StatelessWidget {
  const CustomerInfoData({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: TextStyle(
            color: const Color(0xFF5F5F5F),
            fontSize: 18.h,
            fontWeight: FontWeight.w400,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 18).h,
          child: Text(
            value,
            style: TextStyle(
              color: MyColors.raisiniBlack,
              fontSize: 20.h,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

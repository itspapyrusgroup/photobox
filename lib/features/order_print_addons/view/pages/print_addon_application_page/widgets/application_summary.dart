import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_checkbox.dart';

class ApplicationSummary extends StatelessWidget {
  const ApplicationSummary({
    super.key,
    required this.title,
    required this.taken,
    required this.available,
  });

  final String title;
  final int taken;
  final int available;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            '•  $title $taken/$available',
            style: TextStyle(
              color: MyColors.mineSharft,
              fontSize: 24.h,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        MyCheckbox(value: taken / available == 1),
      ],
    );
  }
}

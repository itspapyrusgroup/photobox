import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';

class SystemStatusRow extends StatelessWidget {
  const SystemStatusRow({
    super.key,
    required this.name,
    required this.status,
    this.statusStyle,
  });

  final String name;
  final String status;
  final TextStyle? statusStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 15.h,
      children: [
        Expanded(
          child: Text(
            name,
            style: TextStyle(
              color: MyColors.mineSharft,
              fontWeight: FontWeight.w500,
              fontSize: 18.h,
            ),
          ),
        ),
        Text(
          status,
          style: TextStyle(
            color: MyColors.mineSharft,
            fontWeight: FontWeight.w500,
            fontSize: 18.h,
          ).merge(statusStyle),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_checkbox.dart';

class ServiceTypeOption extends StatelessWidget {
  const ServiceTypeOption({
    super.key,
    required this.name,
    this.isSelected = false,
  });

  final String name;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15).h,
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: MyColors.mineSharft,
                fontSize: 16.h,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          MyCheckbox(value: isSelected),
        ],
      ),
    );
  }
}

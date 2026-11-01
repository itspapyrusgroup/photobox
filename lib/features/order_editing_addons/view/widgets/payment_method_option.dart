import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/widgets/my_checkbox.dart';

class PaymentMethodOption extends StatelessWidget {
  const PaymentMethodOption({
    super.key,
    required this.name,
    this.image,
    this.isSelected = false,
  });

  final String name;
  final Uint8List? image;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5).h,
      child: Row(
        spacing: 10.h,
        children: [
          Image.memory(
            image ?? Uint8List(0),
            width: 30.h,
            height: 30.h,
            cacheWidth: 30.h.toInt(),
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => Image.asset(
              ImageAssets.placeholder,
              width: 30.h,
              height: 30.h,
              cacheWidth: 30.h.toInt(),
            ),
          ),
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: const Color(0xFF5F5F5F),
                fontSize: 18.h,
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

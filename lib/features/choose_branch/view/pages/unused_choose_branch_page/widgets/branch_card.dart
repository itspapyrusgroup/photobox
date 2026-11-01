import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';

class BranchCard extends StatelessWidget {
  const BranchCard({
    super.key,
    this.imageByte,
    required this.name,
  });

  final Uint8List? imageByte;
  final String name;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 500.h,
      height: 390.h,
      child: MyCard(
        padding: EdgeInsets.zero,
        borderRadius: BorderRadius.circular(16).h,
        backgroundColor: MyColors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.memory(
                imageByte ?? Uint8List(0),
                width: 500.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Image.asset(
                  ImageAssets.placeholder,
                  width: 500.h,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 35,
              ).h,
              child: Text(
                name,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: MyColors.mineSharft,
                  fontWeight: FontWeight.w600,
                  fontSize: 28.h,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

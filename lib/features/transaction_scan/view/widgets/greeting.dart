import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

class Greeting extends StatelessWidget {
  const Greeting({
    super.key,
    required this.customerName,
    required this.onStartButtonPressed,
    required this.onBackButtonPressed,
  });

  final String customerName;
  final void Function()? onStartButtonPressed;
  final VoidCallback onBackButtonPressed;

  @override
  Widget build(BuildContext context) {
    final isNameOneWord = customerName.split(' ').length == 1;
    final firstName = customerName.split(' ').first;
    final lastName = isNameOneWord
        ? ''
        : customerName
            .split(' ')
            .getRange(1, customerName.split(' ').length)
            .join(' ');

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Hola,',
          style: TextStyle(
            color: MyColors.oldLavender,
            fontWeight: FontWeight.w300,
            fontSize: 24.h,
            shadows: textShadow,
          ),
        ),
        SizedBox(height: 24.h),
        Text.rich(
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 96.h,
            fontWeight: FontWeight.w700,
            height: 90 / 96,
            shadows: textShadow,
          ),
          TextSpan(
            children: [
              TextSpan(
                text: firstName,
                style: const TextStyle(color: Color(0xFFf48395)),
              ),
              TextSpan(
                text: ' $lastName',
                style: const TextStyle(color: MyColors.lightWisteria),
              ),
            ],
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          'Prepare yourself and\ntap below to start your session!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: MyColors.oldLavender,
            fontWeight: FontWeight.w300,
            fontSize: 24.h,
            shadows: textShadow,
          ),
        ),
        SizedBox(height: 50.h),
        ThemedButton.primary(
          title: 'START',
          onPressed: onStartButtonPressed,
        ),
        SizedBox(height: 16.h),
        TextButton.icon(
          onPressed: onBackButtonPressed,
          icon: const Icon(Icons.arrow_back_rounded),
          label: const Text('BACK'),
        ),
      ],
    );
  }
}

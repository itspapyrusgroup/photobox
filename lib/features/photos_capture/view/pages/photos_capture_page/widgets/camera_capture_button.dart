import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

class CameraCaptureButton extends StatelessWidget {
  const CameraCaptureButton({
    super.key,
    this.onTap,
    this.startMode = false,
  });

  final void Function()? onTap;
  final bool startMode;

  @override
  Widget build(BuildContext context) {
    if (startMode) return _StartCaptureButton(onTap: onTap);
    return _CircularCaptureButton(onTap: onTap);
  }
}

class _StartCaptureButton extends StatelessWidget {
  const _StartCaptureButton({required this.onTap});

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(5).h,
        decoration: BoxDecoration(
          border: Border.all(color: MyColors.white, width: 2.h),
          borderRadius: BorderRadius.circular(100).h,
          color: const Color(0xFFD9D9D9),
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100).h,
            color: MyColors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 20).h,
            child: Text(
              'START',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: MyColors.raisiniBlack,
                fontSize: 40.h,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CircularCaptureButton extends StatelessWidget {
  const _CircularCaptureButton({required this.onTap});

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Pressable(
      onTap: onTap,
      child: Container(
        width: 80.h,
        height: 80.h,
        padding: const EdgeInsets.all(5).h,
        decoration: BoxDecoration(
          border: Border.all(color: MyColors.white, width: 2.h),
          color: const Color(0xFFD9D9D9),
          shape: BoxShape.circle,
        ),
        child: const DecoratedBox(
          decoration: BoxDecoration(
            color: MyColors.white,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

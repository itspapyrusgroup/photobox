import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';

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
      child: Semantics(
        button: true,
        label: 'Mulai foto',
        child: PulseRing(
          color: StudioColors.paper,
          child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 52, vertical: 24).h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: StudioColors.paper,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 24.h,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 16.h,
            children: [
              Container(
                width: 26.h,
                height: 26.h,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: StudioColors.record,
                ),
              ),
              Text(
                'Mulai foto',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: StudioColors.ink,
                  fontSize: 38.h,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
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
      child: Semantics(
        button: true,
        label: 'Ambil foto berikutnya',
        child: Container(
          width: 104.h,
          height: 104.h,
          padding: const EdgeInsets.all(10).h,
          decoration: BoxDecoration(
            border: Border.all(color: StudioColors.paper, width: 6.h),
            shape: BoxShape.circle,
          ),
          child: const DecoratedBox(
            decoration: BoxDecoration(
              color: StudioColors.record,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

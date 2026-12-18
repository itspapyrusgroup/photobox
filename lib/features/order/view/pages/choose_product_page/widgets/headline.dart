import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';

class Headline extends StatelessWidget {
  const Headline({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Pilih paketmu',
      textAlign: TextAlign.center,
      style: StudioText.display(56.h),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';

class Subheadline extends StatelessWidget {
  const Subheadline({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Pilih paket, isi data, lalu bayar. Kode untuk masuk booth dikirim ke WhatsApp kamu.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: MyColors.oldLavender,
        fontWeight: FontWeight.w300,
        fontSize: 24.h,
        height: 35 / 24,
        shadows: textShadow,
      ),
    );
  }
}

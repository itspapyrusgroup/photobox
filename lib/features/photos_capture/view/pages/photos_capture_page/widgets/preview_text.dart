import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';

/// Judul dialog pratinjau. Kolomnya sempit (foto portrait memakai sebagian besar lebar dialog), jadi teks
/// otomatis diperkecil agar tidak melebar menimpa foto di sebelahnya.
class PreviewText extends StatelessWidget {
  const PreviewText({super.key});

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Text(
        'Suka\nhasilnya?',
        style: StudioText.display(80.h),
      ),
    );
  }
}

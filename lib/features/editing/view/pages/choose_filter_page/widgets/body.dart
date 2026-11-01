import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filter_selector.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filtered_photo_list.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 30.h,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Expanded(child: FilteredPhotoList()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30).h,
          child: const FilterSelector(),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_background_page/widgets/background_category_list.dart';

class BackgroundSelectorHeader extends StatelessWidget {
  const BackgroundSelectorHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30).h,
      child: Row(
        spacing: 80.h,
        children: [
          Text(
            'Backgrounds',
            style: TextStyle(
              color: Colors.black,
              fontSize: 24.h,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: BackgroundCategoryList(),
            ),
          ),
        ],
      ),
    );
  }
}

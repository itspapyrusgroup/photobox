import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_stickers_page/widgets/sticker_category_list.dart';

class StickerSelectorHeader extends StatelessWidget {
  const StickerSelectorHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30).h,
      child: Row(
        children: [
          Text(
            'Stiker',
            style: TextStyle(
              color: Colors.black,
              fontSize: 24.h,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(width: 15.h),
          Icon(
            Icons.touch_app,
            color: MyColors.jumbo,
            size: 24.h,
          ),
          SizedBox(width: 5.h),
          Text(
            'tekan lama lalu tarik ke foto',
            style: TextStyle(
              color: MyColors.jumbo,
              fontSize: 24.h,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: 40.h),
          const Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: StickerCategoryList(),
            ),
          ),
        ],
      ),
    );
  }
}

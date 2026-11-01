import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_stickers_page/widgets/sticker_list.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_stickers_page/widgets/sticker_selector_header.dart';

class StickerSelector extends StatelessWidget {
  const StickerSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return MyCard(
      padding: const EdgeInsets.symmetric(vertical: 30).h,
      child: Column(
        spacing: 24.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const StickerSelectorHeader(),
          const Expanded(child: StickerList()),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_background_page/widgets/background_list.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_background_page/widgets/background_selector_header.dart';

class BackgroundSelector extends StatelessWidget {
  const BackgroundSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return MyCard(
      padding: const EdgeInsets.symmetric(vertical: 30).h,
      child: Column(
        spacing: 24.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const BackgroundSelectorHeader(),
          const Expanded(child: BackgroundList()),
        ],
      ),
    );
  }
}

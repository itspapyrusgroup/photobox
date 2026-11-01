import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filter_list.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filter_selector_header.dart';

class FilterSelector extends StatelessWidget {
  const FilterSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return MyCard(
      padding: const EdgeInsets.symmetric(vertical: 30).h,
      child: Column(
        spacing: 15.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const FilterSelectorHeader(),
          const FilterList(),
        ],
      ),
    );
  }
}

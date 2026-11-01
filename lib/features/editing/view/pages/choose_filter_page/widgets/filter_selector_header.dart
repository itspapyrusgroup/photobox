import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_filter_page/widgets/filter_category_list.dart';

class FilterSelectorHeader extends StatelessWidget {
  const FilterSelectorHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30).h,
      child: Row(
        spacing: 30.h,
        children: [
          Expanded(
            flex: 40,
            child: Text(
              'Choose the best filter!',
              style: TextStyle(
                color: Colors.black,
                fontSize: 24.h,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Expanded(
            flex: 60,
            child: Align(
              alignment: Alignment.centerRight,
              child: FilterCategoryList(),
            ),
          ),
        ],
      ),
    );
  }
}

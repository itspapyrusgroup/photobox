import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';

class NumberedPagination extends StatelessWidget {
  const NumberedPagination({
    super.key,
    required this.currentPage,
    required this.isLoading,
    required this.hasMore,
    required this.onPageSelected,
    this.totalPages,
  });

  final int currentPage;
  final int? totalPages;
  final bool hasMore;
  final bool isLoading;
  final ValueChanged<int> onPageSelected;

  List<int?> _visiblePages(int total) {
    if (total <= 12) {
      return List<int?>.generate(total, (index) => index + 1);
    }

    if (currentPage <= 6) {
      return [...List<int>.generate(10, (index) => index + 1), null, total - 1, total];
    }

    if (currentPage >= total - 5) {
      return [1, null, ...List<int>.generate(10, (index) => total - 9 + index)];
    }

    return [
      1,
      null,
      currentPage - 2,
      currentPage - 1,
      currentPage,
      currentPage + 1,
      currentPage + 2,
      null,
      total - 1,
      total,
    ];
  }

  Widget _button({
    required Widget child,
    required VoidCallback? onPressed,
    bool selected = false,
    bool muted = false,
  }) {
    return SizedBox(
      width: 42.h,
      height: 44.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          foregroundColor: selected ? Colors.white : MyColors.lightWisteria,
          backgroundColor: selected
              ? MyColors.lightWisteria
              : muted
                  ? const Color(0xFFE8EBEF)
                  : Colors.white,
          side: const BorderSide(color: Color(0xFFD5DAE0)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.h),
          ),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = totalPages ?? (hasMore ? currentPage + 1 : currentPage);
    final pages = _visiblePages(total);

    return Padding(
      padding: EdgeInsets.only(top: 16.h),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          spacing: 6.h,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _button(
              child: Icon(Icons.chevron_left, size: 20.h),
              onPressed: currentPage > 1 && !isLoading
                  ? () => onPageSelected(currentPage - 1)
                  : null,
              muted: currentPage == 1,
            ),
            for (final page in pages)
              if (page == null)
                _button(
                  child: Text('...', style: TextStyle(fontSize: 16.h)),
                  onPressed: null,
                  muted: true,
                )
              else
                _button(
                  child: Text('$page', style: TextStyle(fontSize: 16.h)),
                  onPressed: page == currentPage ||
                          isLoading ||
                          (page > currentPage &&
                              !hasMore &&
                              totalPages == null)
                      ? null
                      : () => onPageSelected(page),
                  selected: page == currentPage,
                ),
            _button(
              child: Icon(Icons.chevron_right, size: 20.h),
              onPressed: hasMore && !isLoading
                  ? () => onPageSelected(currentPage + 1)
                  : null,
              muted: !hasMore,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

class RefreshButton extends StatelessWidget {
  const RefreshButton({
    super.key,
    required this.refreshAction,
    required this.isRefreshing,
  });

  final void Function() refreshAction;
  final bool isRefreshing;

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      color: MyColors.jumbo,
      fontSize: 18.h,
    );

    return isRefreshing
        ? Row(
            spacing: 8.h,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox.square(
                dimension: textStyle.fontSize,
                child: const CircularProgressIndicator(strokeWidth: 2),
              ),
              Text('Refreshing', style: textStyle),
            ],
          )
        : Pressable(
            onTap: refreshAction,
            slop: const EdgeInsets.all(15).h,
            child: Text('Refresh', style: textStyle),
          );
  }
}

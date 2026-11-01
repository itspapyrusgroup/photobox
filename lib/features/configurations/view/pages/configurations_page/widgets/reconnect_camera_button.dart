import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';

class ReconnectCameraButton extends StatelessWidget {
  const ReconnectCameraButton({
    super.key,
    required this.onTap,
    required this.isRefreshing,
  });

  final void Function() onTap;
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
              Text('Reconnecting', style: textStyle),
            ],
          )
        : Pressable(
            onTap: onTap,
            slop: const EdgeInsets.all(15).h,
            child: Text('Reconnect', style: textStyle),
          );
  }
}

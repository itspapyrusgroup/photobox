import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';

/// A small inline progress indicator that can be used within a row or column.
//
/// If [size] is provided, it is used as the height of the indicator. Otherwise, it
/// defaults to 100 logical pixels.
class InlineProgressIndicator extends StatelessWidget {
  const InlineProgressIndicator({
    super.key,
    this.size,
  });

  final double? size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        ImageAssets.progressIndicator,
        height: size ?? 100.h,
        width: size ?? 100.h,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class CapturedPhotoCard extends ConsumerWidget {
  const CapturedPhotoCard({
    super.key,
    this.imagePath,
    this.height,
    this.order,
  });

  final String? imagePath;
  final double? height;
  final int? order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getPhotoBytesProvider(imagePath);

    final finalHeight = height ?? 386.h;

    return ColoredBox(
      color: const Color(0xFFDCDCDC),
      child: Stack(
        children: [
          if (imagePath == null)
            SizedBox(height: finalHeight.h)
          else
            AsyncValueWidget(
              value: ref.watch(provider),
              refreshAction: () => ref.invalidate(provider),
              skipLoadingOnRefresh: true,
              data: (data) => Image.memory(
                data!.fileBytes,
                height: finalHeight.h,
                cacheHeight: finalHeight.h.toInt(),
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Image.asset(
                  ImageAssets.placeholder,
                  height: finalHeight.h,
                  cacheHeight: finalHeight.h.toInt(),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          if (order != null)
            Positioned.fill(
              child: Center(
                child: Text(
                  '$order',
                  style: TextStyle(
                    color: MyColors.white,
                    fontSize: 64.h,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

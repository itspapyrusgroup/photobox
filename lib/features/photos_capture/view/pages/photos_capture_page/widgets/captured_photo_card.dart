import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';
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
    final isEmpty = imagePath == null;

    return Container(
      decoration: BoxDecoration(
        color: isEmpty
            ? StudioColors.ink.withValues(alpha: 0.35)
            : StudioColors.paper,
        border: Border.all(
          color: isEmpty ? StudioColors.paper.withValues(alpha: 0.7) : StudioColors.paper,
          width: isEmpty ? 2 : 4,
        ),
      ),
      child: Stack(
        children: [
          if (isEmpty)
            SizedBox(height: finalHeight.h)
          else
            // Foto baru "meloncat" masuk ke daftar.
            EntranceAnimation(
              key: ValueKey(imagePath),
              offsetY: 0,
              fromScale: 0.6,
              duration: const Duration(milliseconds: 450),
              child: AsyncValueWidget(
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
            ),
          if (order != null && isEmpty)
            Positioned.fill(
              child: Center(
                child: Text(
                  '$order',
                  style: TextStyle(
                    color: StudioColors.paper,
                    fontSize: 40.h,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          if (order != null && !isEmpty)
            Positioned(
              left: 6.h,
              top: 6.h,
              child: Container(
                width: 30.h,
                height: 30.h,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: StudioColors.ink,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$order',
                  style: TextStyle(
                    color: StudioColors.paper,
                    fontSize: 16.h,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

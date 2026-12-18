import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

/// "Foto 3 dari 6" + titik progres (konsep "Studio Kertas"): pelanggan selalu tahu posisinya di sesi.
class CapturedPhotosCounter extends ConsumerWidget {
  const CapturedPhotosCounter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (photosQuota, taken) = ref.watch(photosCaptureViewmodelProvider
        .select((v) => (v.photosQuota, v.capturedPhotoPaths.length)));

    if (photosQuota == null) return const SizedBox.shrink();

    final current = (taken + 1).clamp(1, photosQuota);
    final done = taken >= photosQuota;
    // Titik hanya bila jumlahnya masuk akal untuk ditampilkan.
    final showDots = photosQuota <= 12;

    return _Chip(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 14.h,
        children: [
          Text(
            done ? '$photosQuota foto selesai' : 'Foto $current dari $photosQuota',
            style: TextStyle(
              color: StudioColors.paper,
              fontSize: 24.h,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (showDots)
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6.h,
              children: [
                for (var i = 0; i < photosQuota; i++)
                  Container(
                    width: 14.h,
                    height: 14.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i < taken
                          ? StudioColors.mint
                          : i == taken
                              ? StudioColors.record
                              : Colors.transparent,
                      border: i > taken
                          ? Border.all(color: StudioColors.muted, width: 2.h)
                          : null,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12).h,
      decoration: BoxDecoration(
        color: StudioColors.ink.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(999),
      ),
      child: child,
    );
  }
}

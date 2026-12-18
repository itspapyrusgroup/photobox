import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/assets.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/features/editing/repositories/document_thumbnails.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

/// Kartu stiker di daftar pilihan.
///
/// - TAMPILAN memakai thumbnail kecil (cache di perangkat, ikut Sync), bukan berkas penuh: mendecode puluhan
///   PNG resolusi penuh sekaligus membuat daftar patah-patah dan menghabiskan memori tab.
/// - Stiker yang DIPASANG (ketuk/tarik) tetap memakai berkas penuh agar hasil cetak tajam. Berkas penuh dimuat
///   di latar; sebelum siap, ketukan menunggu sebentar dan seret belum aktif.
class StickerCard extends ConsumerWidget {
  const StickerCard({
    super.key,
    required this.imagePath,
    this.onTap,
  });

  final String imagePath;
  final void Function(Uint8List imageBytes)? onTap;

  static double get _size => 120.h;

  Widget _image(Uint8List bytes) => Image.memory(
        bytes,
        width: _size,
        height: _size,
        // 2x ukuran tampil: tajam di layar rapat piksel tanpa decode resolusi penuh.
        cacheWidth: (_size * 2).round(),
        fit: BoxFit.contain,
        gaplessPlayback: true,
        errorBuilder: (_, __, ___) => Image.asset(
          ImageAssets.placeholder,
          width: _size,
          height: _size,
          fit: BoxFit.cover,
        ),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final thumbProvider = getDocumentThumbnailProvider(imagePath);
    final fullProvider = getDocumentProvider(imagePath);
    final thumb = ref.watch(thumbProvider);
    final full = ref.watch(fullProvider);

    // Thumbnail bila ada; bila gagal diunduh, pakai berkas penuh sebagai tampilan.
    final displayBytes = thumb.valueOrNull ?? full.valueOrNull;
    final fullBytes = full.valueOrNull;

    Widget content;
    if (displayBytes == null) {
      content = thumb.hasError && full.hasError
          ? AsyncValueWidget(
              value: full,
              refreshAction: () {
                ref.invalidate(thumbProvider);
                ref.invalidate(fullProvider);
              },
              data: (_) => const SizedBox.shrink(),
            )
          : const Center(child: InlineProgressIndicator());
    } else {
      final image = _image(displayBytes);
      content = Padding(
        padding: const EdgeInsets.all(44).h,
        child: GestureDetector(
          onTap: () async {
            final bytes = fullBytes ?? await ref.read(fullProvider.future);
            if (bytes != null) onTap?.call(bytes);
          },
          child: fullBytes == null
              ? image
              : LongPressDraggable<Uint8List>(
                  data: fullBytes,
                  feedback: _image(displayBytes),
                  childWhenDragging: Opacity(opacity: 0.2, child: image),
                  child: image,
                ),
        ),
      );
    }

    // RepaintBoundary: kartu tidak ikut digambar ulang saat daftar digeser atau stiker lain diseret.
    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: StudioColors.line, width: 1.5),
        ),
        child: AspectRatio(aspectRatio: 1, child: content),
      ),
    );
  }
}

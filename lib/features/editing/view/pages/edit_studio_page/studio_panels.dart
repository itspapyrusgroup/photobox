import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/layout_card.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/photo_card.dart';
import 'package:papyrusphotobox/features/editing/view/pages/choose_layout_page/widgets/photo_list.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

/// Pratinjau tab Filter: SEMUA foto terpilih ditampilkan utuh (tidak terpotong) dalam kisi yang mengisi seluruh area.
/// Jumlah kolom menyesuaikan banyaknya foto (1 -> 1 kolom, 2-4 -> 2 kolom, selebihnya 3 kolom).
class FilterPreviewGrid extends ConsumerWidget {
  const FilterPreviewGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(
      editingViewmodelProvider
          .select((v) => v.filteredSelectedPhotos ?? v.selectedPhotos),
    );
    final filterId = ref.watch(
      editingViewmodelProvider.select((v) => v.ui.selectedFilterId),
    );

    final count = photos.length;
    final columns = count <= 1 ? 1 : (count <= 4 ? 2 : 3);
    final rows = count == 0 ? 0 : (count / columns).ceil();

    return Container(
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: StudioColors.paperDark,
        borderRadius: BorderRadius.circular(12.h),
      ),
      child: count == 0
          ? Center(
              child: Text(
                'Belum ada foto yang dipilih.',
                style: StudioText.body(20.h, weight: FontWeight.w700),
              ),
            )
          : Column(
              spacing: 12.h,
              children: [
                for (var r = 0; r < rows; r++)
                  Expanded(
                    child: Row(
                      spacing: 12.h,
                      children: [
                        for (var c = 0; c < columns; c++)
                          Expanded(
                            child: r * columns + c < count
                                ? _FilterTile(
                                    key: ValueKey('$filterId-${r * columns + c}'),
                                    bytes: photos[r * columns + c].fileBytes,
                                  )
                                : const SizedBox.shrink(),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}

class _FilterTile extends StatelessWidget {
  const _FilterTile({super.key, required this.bytes});

  final Uint8List bytes;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: StudioColors.line, width: 1.5),
      ),
      child: Padding(
        padding: EdgeInsets.all(6.h),
        child: Image.memory(
          bytes,
          // Utuh di dalam kotaknya; decode dibatasi agar memori tab tidak penuh.
          fit: BoxFit.contain,
          cacheHeight: 900,
          gaplessPlayback: true,
          filterQuality: FilterQuality.medium,
        ),
      ),
    );
  }
}

/// Panel tab Layout: strip layout yang ringkas di atas, galeri foto di bawah yang memakai SELURUH sisa ruang
/// (foto dibuat setinggi area tersedia, bukan 160 px tetap) supaya foto yang akan dimasukkan ke layout terlihat jelas.
class StudioLayoutPanel extends StatelessWidget {
  const StudioLayoutPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14.h,
      children: const [
        _LayoutStrip(),
        Expanded(child: _PhotoGallery()),
      ],
    );
  }
}

class _LayoutStrip extends ConsumerWidget {
  const _LayoutStrip();

  void _onLayoutSelected(WidgetRef ref, LayoutModel layout) {
    final canvasIndex = ref
        .read(editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    ref.read(editingViewmodelProvider.notifier)
      ..setCanvasLayout(canvasIndex, layout)
      ..setUiSelectedCanvasPhoto(null);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = getLayoutsProvider;

    final selectedCanvasIndex = ref.watch(
        editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    final selectedLayoutId = ref.watch(editingViewmodelProvider.select((v) =>
        v.canvases.elementAtOrNull(selectedCanvasIndex)?.layout.layoutId));

    return MyCard(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8.h,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.h),
            child: Text(
              'Layout',
              style: StudioText.body(
                20.h,
                weight: FontWeight.w800,
                color: StudioColors.ink,
              ),
            ),
          ),
          AsyncValueWidget(
            value: ref.watch(provider),
            refreshAction: () => ref.invalidate(provider),
            skipLoadingOnRefresh: true,
            loading: (defaultWidget) =>
                SizedBox(height: 108.h, child: defaultWidget),
            data: (data) => SizedBox(
              height: 108.h,
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 6.h),
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 12.h,
                  children: [
                    for (final layout in data)
                      Pressable(
                        onTap: () => _onLayoutSelected(ref, layout),
                        child: LayoutCard(
                          layout: layout,
                          isSelected: layout.layoutId == selectedLayoutId,
                          height: 96.h,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PhotoGallery extends ConsumerWidget {
  const _PhotoGallery();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(editingViewmodelProvider
        .select((v) => v.filteredSelectedPhotos ?? v.selectedPhotos));
    // Byte foto yang sudah ditempatkan di layout mana pun (objek yang sama dengan daftar galeri).
    final placedBytes = ref.watch(editingViewmodelProvider.select((v) => [
          for (final canvas in v.canvases)
            for (final p in canvas.photos.values) p.imageByte,
        ]));

    return MyCard(
      padding: EdgeInsets.all(20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12.h,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10.h,
            children: [
              Text(
                'Fotomu',
                style: StudioText.body(
                  20.h,
                  weight: FontWeight.w800,
                  color: StudioColors.ink,
                ),
              ),
              Icon(Icons.touch_app_outlined,
                  size: 22.h, color: StudioColors.muted),
              Expanded(
                child: Text(
                  'Sentuh foto untuk memasangnya, atau tekan lama lalu tarik ke slot. Tekan X di kanvas untuk melepas.',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: StudioText.body(15.h, height: 1.25),
                ),
              ),
            ],
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // Foto dibuat setinggi area yang tersedia (maksimal 420) agar sebesar mungkin.
                final photoHeight =
                    constraints.maxHeight.clamp(120.0, 420.0).toDouble();

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    spacing: 14.h,
                    children: [
                      for (final photo in photos)
                        PhotoCard(
                          imageBytes: photo.fileBytes,
                          height: photoHeight,
                          isUsed: placedBytes
                              .any((b) => identical(b, photo.fileBytes)),
                          onTap: () {
                            final placed = placePhotoInNextEmptyFrame(
                                ref, photo.fileBytes);
                            if (!placed) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Semua slot sudah terisi.'),
                                ),
                              );
                            }
                          },
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

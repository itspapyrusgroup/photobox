import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart' show CupertinoSlidingSegmentedControl;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/image.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/utils/app_event_reporter.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/photobooth_canvas.dart';
import 'package:papyrusphotobox/features/editing/model/editing_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class CanvasView extends ConsumerWidget {
  const CanvasView({
    super.key,
    this.showBackground = true,
    this.showPlaceholder = false,
    this.showPhotos = true,
    this.showStickers = true,
    this.viewMode = false,
    this.enablePhotoSetting = false,
    this.enablePhotoRemove = false,
    this.enablePhotoSwitch = false,
  });

  final bool showBackground;
  final bool showPlaceholder;
  final bool showPhotos;
  final bool showStickers;
  final bool enablePhotoSetting;

  /// Tampilkan tombol X pada slot berisi foto untuk mengeluarkan foto dari layout (halaman pilih layout).
  final bool enablePhotoRemove;

  /// Izinkan tukar posisi foto antar slot lewat drag & drop (tekan lama lalu tarik ke slot lain).
  final bool enablePhotoSwitch;

  /// Freezes elements to prevent moving elements by accident. Defaults to true.
  /// Enables widget capturing which is need when exporting the widget.
  final bool viewMode;

  void _onCanvasSelected(WidgetRef ref, int index) {
    ref.read(editingViewmodelProvider.notifier).setUiSelectedCanvasIndex(index);
  }

  void _onPhotoDropped(WidgetRef ref, int canvasIndex, CanvasPhotoModel photo) {
    ref.read(editingViewmodelProvider.notifier)
      ..setCanvasPhoto(canvasIndex, photo)
      ..setUiSelectedCanvasPhoto(null);
  }

  void _onPhotoRemoved(WidgetRef ref, int canvasIndex, int zIndex) {
    ref
        .read(editingViewmodelProvider.notifier)
        .removeCanvasPhoto(canvasIndex, zIndex);
  }

  void _onCanvasPhotoPressed(
    WidgetRef ref,
    int canvasIndex,
    int photoIndex,
  ) {
    ref
        .read(editingViewmodelProvider.notifier)
        .setUiSelectedCanvasPhoto(UiSelectedCanvasPhotoModel(
          canvasIndex: canvasIndex,
          photoIndex: photoIndex,
        ));
  }

  void _onCanvasPhotoSettingsUpdated(
    WidgetRef ref,
    UiSelectedCanvasPhotoModel selectedCanvasPhoto,
    CanvasPhotoSettingsModel canvasPhotoSettings,
  ) {
    ref.read(editingViewmodelProvider.notifier).setCanvasPhotoSettings(
          selectedCanvasPhoto.canvasIndex,
          selectedCanvasPhoto.photoIndex,
          (oldSettings) => canvasPhotoSettings,
        );
  }

  void _onStickersUpdated(
    WidgetRef ref,
    int canvasIndex,
    List<CanvasStickerModel> stickers,
  ) {
    ref
        .read(editingViewmodelProvider.notifier)
        .setCanvasStickers(canvasIndex, stickers);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLayoutsLoaded = ref.watch(getLayoutsProvider) is AsyncData;
    final canvases =
        ref.watch(editingViewmodelProvider.select((v) => v.canvases));
    final selectedCanvasIndex = ref.watch(
        editingViewmodelProvider.select((v) => v.ui.selectedCanvasIndex));
    final selectedCanvas = canvases.elementAtOrNull(selectedCanvasIndex);
    final selectedPhotoIndex = ref.watch(editingViewmodelProvider
        .select((v) => v.ui.selectedCanvasPhoto?.photoIndex));

    if (!isLayoutsLoaded) {
      return const AspectRatio(
        aspectRatio: photoAspectRatio,
        child: ColoredBox(
          color: Colors.white,
          child: Center(
            child: FullscreenProgressIndicator(text: 'Loading layouts...'),
          ),
        ),
      );
    }

    if (canvases.isEmpty) {
      return const AspectRatio(
        aspectRatio: photoAspectRatio,
        child: ColoredBox(
          color: Colors.white,
          child: Center(child: ErrorMessage(message: 'Canvas not found.')),
        ),
      );
    }

    return Column(
      spacing: 30.h,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (canvases.length > 1)
          CupertinoSlidingSegmentedControl<int>(
            groupValue: selectedCanvasIndex,
            padding: const EdgeInsets.all(10).h,
            onValueChanged: (value) {
              if (value != null) {
                _onCanvasSelected(ref, value);
              }
            },
            children: {
              for (var i = 0; i < canvases.length; i++)
                i: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ).h,
                  child: Text('Canvas ${i + 1}'),
                )
            },
          ),
        Expanded(
          child: AnimatedSize(
            duration: const Duration(milliseconds: 500),
            curve: Curves.fastOutSlowIn,
            alignment: Alignment.centerLeft,
            child: selectedCanvas == null
                ? const AspectRatio(
                    aspectRatio: photoAspectRatio,
                    child: ColoredBox(
                      color: Colors.white,
                      child: Center(
                        child: ErrorMessage(message: 'Please select layout.'),
                      ),
                    ),
                  )
                : FittedBox(
                    fit: BoxFit.contain,
                    child: ColoredBox(
                      color: MyColors.white,
                      child: IgnorePointer(
                        ignoring: viewMode,
                        child: PhotoboothCanvas(
                          key: ValueKey(
                              'canvas-view-canvas-${selectedCanvas.id}'),
                          layout: selectedCanvas.layout,
                          photos: selectedCanvas.photos,
                          selectedPhotoIndex:
                              enablePhotoSetting ? selectedPhotoIndex : null,
                          backgroundImageByte:
                              selectedCanvas.background?.imageByte,
                          backgroundPosition: selectedCanvas
                              .background?.layoutBackground.backgroundPosition,
                          stickers: selectedCanvas.stickers,
                          onPhotoDropped: (zIndex, imageByte) =>
                              _onPhotoDropped(
                            ref,
                            selectedCanvasIndex,
                            CanvasPhotoModel(
                              id: zIndex,
                              imageByte: imageByte,
                              settings: const CanvasPhotoSettingsModel(),
                            ),
                          ),
                          onPhotoRemoved: enablePhotoRemove
                              ? (zIndex) => _onPhotoRemoved(
                                  ref, selectedCanvasIndex, zIndex)
                              : null,
                          onPhotoPressed: enablePhotoSetting
                              ? (photoIndex, photo) => _onCanvasPhotoPressed(
                                    ref,
                                    selectedCanvasIndex,
                                    photoIndex,
                                  )
                              : null,
                          onPhotoSettingsUpdated: enablePhotoSetting
                              ? (photoIndex, photoSettings) {
                                  if (photoIndex != selectedPhotoIndex) {
                                    return;
                                  }
                                  _onCanvasPhotoSettingsUpdated(
                                    ref,
                                    UiSelectedCanvasPhotoModel(
                                      canvasIndex: selectedCanvasIndex,
                                      photoIndex: photoIndex,
                                    ),
                                    photoSettings,
                                  );
                                }
                              : null,
                          onStickersUpdated: (stickers) => _onStickersUpdated(
                            ref,
                            selectedCanvasIndex,
                            stickers,
                          ),
                          enablePhotoSwitch: enablePhotoSwitch,
                          onPhotoSwapped: enablePhotoSwitch
                              ? (fromPhotoIndex, toPhotoIndex) {
                                  final timing = Stopwatch()..start();
                                  ref
                                      .read(editingViewmodelProvider.notifier)
                                      .swapCanvasPhotos(
                                        selectedCanvasIndex,
                                        fromPhotoIndex,
                                        toPhotoIndex,
                                      );
                                  final syncMs = timing.elapsedMilliseconds;
                                  WidgetsBinding.instance.endOfFrame.then((_) {
                                    final totalMs = timing.elapsedMilliseconds;
                                    if (totalMs >= 350) {
                                      appEventReporter?.reportEvent(
                                        type: 'swap_perf',
                                        message:
                                            'sync=${syncMs}ms frame=${totalMs}ms',
                                      );
                                    }
                                  });
                                }
                              : null,
                          onEmptyTap: enablePhotoSetting
                              ? () => ref
                                  .read(editingViewmodelProvider.notifier)
                                  .setUiSelectedCanvasPhoto(null)
                              : null,
                          showBackground: showBackground,
                          showPlaceholder: showPlaceholder,
                          showPhotos: showPhotos,
                          showStickers: showStickers,
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

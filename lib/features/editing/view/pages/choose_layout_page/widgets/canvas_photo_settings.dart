import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:collection/collection.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/canvas_photo.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/pressable.dart';
import 'package:papyrusphotobox/features/editing/model/editing_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class CanvasPhotoSettings extends ConsumerWidget {
  const CanvasPhotoSettings({super.key});

  void _resetTransformation(
    WidgetRef ref,
    UiSelectedCanvasPhotoModel selectedCanvasPhoto,
  ) {
    ref.read(editingViewmodelProvider.notifier).setCanvasPhotoSettings(
          selectedCanvasPhoto.canvasIndex,
          selectedCanvasPhoto.photoIndex,
          (oldSettings) => oldSettings.copyWith(
            scale: 1.0,
            rotation: 0.0,
            offset: Offset.zero,
          ),
        );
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

  void _updateScale(
    WidgetRef ref,
    UiSelectedCanvasPhotoModel selectedCanvasPhoto,
    double delta,
  ) {
    ref.read(editingViewmodelProvider.notifier).setCanvasPhotoSettings(
          selectedCanvasPhoto.canvasIndex,
          selectedCanvasPhoto.photoIndex,
          (oldSettings) => oldSettings.copyWith(
            scale: (oldSettings.scale + delta).clamp(0.5, 3.0),
          ),
        );
  }

  void _updateRotation(
    WidgetRef ref,
    UiSelectedCanvasPhotoModel selectedCanvasPhoto,
    double delta,
  ) {
    ref.read(editingViewmodelProvider.notifier).setCanvasPhotoSettings(
          selectedCanvasPhoto.canvasIndex,
          selectedCanvasPhoto.photoIndex,
          (oldSettings) => oldSettings.copyWith(
            rotation: oldSettings.rotation + delta,
          ),
        );
  }

  void _updateOffset(
    WidgetRef ref,
    UiSelectedCanvasPhotoModel selectedCanvasPhoto,
    Offset delta,
  ) {
    ref.read(editingViewmodelProvider.notifier).setCanvasPhotoSettings(
          selectedCanvasPhoto.canvasIndex,
          selectedCanvasPhoto.photoIndex,
          (oldSettings) => oldSettings.copyWith(
            offset: oldSettings.offset + delta,
          ),
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCanvasPhoto = ref.watch(
        editingViewmodelProvider.select((v) => v.ui.selectedCanvasPhoto));
    final placeholder = ref.watch(editingViewmodelProvider.select((v) =>
        selectedCanvasPhoto == null
            ? null
            : v.canvases[selectedCanvasPhoto.canvasIndex].layout.template
                .elements.photo
                .firstWhereOrNull((frame) =>
                    frame.zIndex == selectedCanvasPhoto.photoIndex)));
    final photo = ref.watch(editingViewmodelProvider.select((v) =>
        selectedCanvasPhoto == null
            ? null
            : v.canvases[selectedCanvasPhoto.canvasIndex]
                .photos[selectedCanvasPhoto.photoIndex]));

    return MyCard(
      padding: const EdgeInsets.all(30).h,
      child: Column(
        spacing: 24.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Photo Settings',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.h,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Pressable(
                onTap: () => ref
                    .read(editingViewmodelProvider.notifier)
                    .setUiSelectedCanvasPhoto(null),
                child: Icon(
                  CupertinoIcons.clear_circled_solid,
                  color: MyColors.jumbo,
                  size: 30.h,
                ),
              )
            ],
          ),
          if (selectedCanvasPhoto != null &&
              placeholder != null &&
              photo != null)
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  spacing: 24.h,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    LimitedBox(
                      maxHeight: 250.h,
                      child: FittedBox(
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        child: ColoredBox(
                          color: const Color(0xFFD1D5DB),
                          child: CanvasPhoto(
                            bytes: photo.imageByte,
                            width: placeholder.width.toDouble(),
                            height: placeholder.height.toDouble(),
                            settings: photo.settings,
                            onSettingsUpdated: (value) =>
                                _onCanvasPhotoSettingsUpdated(
                                    ref, selectedCanvasPhoto, value),
                          ),
                        ),
                      ),
                    ),
                    Wrap(
                      spacing: 20.h,
                      runSpacing: 20.h,
                      alignment: WrapAlignment.center,
                      runAlignment: WrapAlignment.center,
                      children: [
                        Pressable(
                          onTap: () =>
                              _updateScale(ref, selectedCanvasPhoto, 0.1),
                          child: Icon(
                            Icons.zoom_in,
                            color: MyColors.mineSharft,
                            size: 40.h,
                          ),
                        ),
                        Pressable(
                          onTap: () =>
                              _updateScale(ref, selectedCanvasPhoto, -0.1),
                          child: Icon(
                            Icons.zoom_out,
                            color: MyColors.mineSharft,
                            size: 40.h,
                          ),
                        ),
                        Pressable(
                          onTap: () =>
                              _updateRotation(ref, selectedCanvasPhoto, -0.1),
                          child: Icon(
                            Icons.rotate_left,
                            color: MyColors.mineSharft,
                            size: 40.h,
                          ),
                        ),
                        Pressable(
                          onTap: () =>
                              _updateRotation(ref, selectedCanvasPhoto, 0.1),
                          child: Icon(
                            Icons.rotate_right,
                            color: MyColors.mineSharft,
                            size: 40.h,
                          ),
                        ),
                        Pressable(
                          onTap: () => _updateOffset(
                              ref, selectedCanvasPhoto, const Offset(0, -10)),
                          child: Icon(
                            Icons.arrow_upward,
                            color: MyColors.mineSharft,
                            size: 40.h,
                          ),
                        ),
                        Pressable(
                          onTap: () => _updateOffset(
                              ref, selectedCanvasPhoto, const Offset(0, 10)),
                          child: Icon(
                            Icons.arrow_downward,
                            color: MyColors.mineSharft,
                            size: 40.h,
                          ),
                        ),
                        Pressable(
                          onTap: () => _updateOffset(
                              ref, selectedCanvasPhoto, const Offset(-10, 0)),
                          child: Icon(
                            Icons.arrow_back,
                            color: MyColors.mineSharft,
                            size: 40.h,
                          ),
                        ),
                        Pressable(
                          onTap: () => _updateOffset(
                              ref, selectedCanvasPhoto, const Offset(10, 0)),
                          child: Icon(
                            Icons.arrow_forward,
                            color: MyColors.mineSharft,
                            size: 40.h,
                          ),
                        ),
                        Pressable(
                          onTap: () =>
                              _resetTransformation(ref, selectedCanvasPhoto),
                          child: Icon(
                            Icons.restart_alt,
                            color: MyColors.mineSharft,
                            size: 40.h,
                          ),
                        ),
                      ],
                    ),
                    TextButton.icon(
                      onPressed: () => ref
                          .read(editingViewmodelProvider.notifier)
                          .removeCanvasPhoto(
                            selectedCanvasPhoto.canvasIndex,
                            selectedCanvasPhoto.photoIndex,
                          ),
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Remove photo from template'),
                      style: TextButton.styleFrom(foregroundColor: Colors.red),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

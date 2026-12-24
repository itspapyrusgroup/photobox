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
      padding: const EdgeInsets.all(16).h,
      child: Column(
        spacing: 16.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Atur foto',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.h,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: selectedCanvasPhoto == null
                    ? null
                    : () => _resetTransformation(ref, selectedCanvasPhoto),
                icon: const Icon(Icons.restart_alt),
                label: const Text('Reset'),
              ),
              SizedBox(width: 8.h),
              FilledButton.icon(
                onPressed: selectedCanvasPhoto == null
                    ? null
                    : () => ref
                        .read(editingViewmodelProvider.notifier)
                        .setUiSelectedCanvasPhoto(null),
                icon: const Icon(Icons.check),
                label: const Text('Selesai'),
              ),
            ],
          ),
          if (selectedCanvasPhoto != null &&
              placeholder != null &&
              photo != null)
            Expanded(
              child: Column(
                spacing: 16.h,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 12.h,
                      children: [
                        Expanded(
                          child: LimitedBox(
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
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 8.h,
                          children: [
                            _controlButton(
                              icon: Icons.zoom_in,
                              onTap: () => _updateScale(
                                  ref, selectedCanvasPhoto, 0.1),
                            ),
                            _controlButton(
                              icon: Icons.zoom_out,
                              onTap: () => _updateScale(
                                  ref, selectedCanvasPhoto, -0.1),
                            ),
                            _controlButton(
                              icon: Icons.rotate_left,
                              onTap: () => _updateRotation(
                                  ref, selectedCanvasPhoto, -0.1),
                            ),
                            _controlButton(
                              icon: Icons.rotate_right,
                              onTap: () => _updateRotation(
                                  ref, selectedCanvasPhoto, 0.1),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 20.h,
                      runSpacing: 20.h,
                      alignment: WrapAlignment.center,
                      runAlignment: WrapAlignment.center,
                      children: [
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
                      ],
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _controlButton({required IconData icon, required VoidCallback onTap}) {
    return Pressable(
      onTap: onTap,
      child: Icon(icon, color: MyColors.mineSharft, size: 36.h),
    );
  }
}

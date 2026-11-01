import 'dart:typed_data';
import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/core/widgets/drag-n-drop-sticker/models/canvas_sticker_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_background_model.dart';
import 'package:papyrusphotobox/features/editing/model/layout_model.dart';

part 'editing_viewmodel_state_model.mapper.dart';

@MappableClass()
class EditingViewmodelStateModel with EditingViewmodelStateModelMappable {
  const EditingViewmodelStateModel({
    required this.sessionTimerSeconds,
    required this.additionalSessionTimerSeconds,
    required this.freeAdditionalSessionTimerSeconds,
    required this.remainingSessionSeconds,
    required this.capturedPhotos,
    required this.selectedPhotoIndexes,
    this.selectedFilter,
    this.filteredSelectedPhotos,
    required this.cachedFilteredSelectedPhotos,
    required this.canvases,
    required this.ui,
  });

  final int sessionTimerSeconds;
  final int additionalSessionTimerSeconds;
  final int freeAdditionalSessionTimerSeconds;
  final int remainingSessionSeconds;
  final List<PhotoFileModel> capturedPhotos;
  final List<int> selectedPhotoIndexes;
  final Uint8List? selectedFilter;
  final List<PhotoFileModel>? filteredSelectedPhotos;
  final Map<Uint8List, List<PhotoFileModel>> cachedFilteredSelectedPhotos;
  final List<CanvasModel> canvases;
  final UiModel ui;

  bool get isSessionActive => remainingSessionSeconds > 0;
  bool get isSessionTimeExtended =>
      additionalSessionTimerSeconds > 0 &&
      additionalSessionTimerSeconds > remainingSessionSeconds;
  bool get hasFreeAdditionalSessionTime =>
      freeAdditionalSessionTimerSeconds > 0;

  CanvasModel? get selectedCanvas =>
      canvases.elementAtOrNull(ui.selectedCanvasIndex);

  List<PhotoFileModel> get selectedPhotos => capturedPhotos
      .whereIndexed((i, e) => selectedPhotoIndexes.contains(i))
      .toList();

  List<CanvasModel> get canvasesWithLayoutAndPhotosIncomplete {
    return canvases.where((e) {
      final slotIds =
          e.layout.template.elements.photo.map((e) => e.zIndex).toList();
      final photoIds = e.photos.keys;
      final occupiedSlots =
          slotIds.where((slotId) => photoIds.contains(slotId));
      final isAllSlotsOccupied = occupiedSlots.length == slotIds.length;
      return !isAllSlotsOccupied;
    }).toList();
  }

  bool get isLayoutPageCompleted =>
      canvasesWithLayoutAndPhotosIncomplete.isEmpty;
  bool get isBackgroundPageCompleted =>
      canvases.isNotEmpty && canvases.every((e) => e.background != null);
}

@MappableClass()
class CanvasModel with CanvasModelMappable {
  const CanvasModel({
    required this.id,
    required this.photos,
    required this.layout,
    this.background,
    required this.stickers,
  });

  final String id;
  final Map<int, CanvasPhotoModel> photos;
  final LayoutModel layout;
  final CanvasBackgroundModel? background;
  final List<CanvasStickerModel> stickers;
}

@MappableClass()
class CanvasPhotoModel with CanvasPhotoModelMappable {
  const CanvasPhotoModel({
    required this.id,
    required this.imageByte,
    required this.settings,
  });

  final int id;
  final Uint8List imageByte;
  final CanvasPhotoSettingsModel settings;
}

@MappableClass()
class CanvasPhotoSettingsModel with CanvasPhotoSettingsModelMappable {
  const CanvasPhotoSettingsModel({
    this.scale = 1.0,
    this.rotation = 0.0,
    this.offset = Offset.zero,
  });

  final double scale;
  final double rotation;
  final Offset offset;
}

@MappableClass()
class CanvasBackgroundModel with CanvasBackgroundModelMappable {
  const CanvasBackgroundModel({
    required this.layoutBackground,
    required this.imageByte,
  });

  final LayoutBackgroundModel layoutBackground;
  final Uint8List imageByte;
}

@MappableClass()
class UiModel with UiModelMappable {
  const UiModel({
    this.selectedCanvasIndex = 0,
    this.selectedFilterCategoryId = 0,
    this.selectedFilterId = 0,
    this.selectedBackgroundCategoryId = 0,
    this.selectedStickerCategoryId = 0,
    this.selectedCanvasPhoto,
    this.selectedStickerDragPosition,
  });

  final int selectedCanvasIndex;
  final int selectedFilterCategoryId;
  final int selectedFilterId;
  final int selectedBackgroundCategoryId;
  final int selectedStickerCategoryId;
  final UiSelectedCanvasPhotoModel? selectedCanvasPhoto;
  final Offset? selectedStickerDragPosition;
}

@MappableClass()
class UiSelectedCanvasPhotoModel with UiSelectedCanvasPhotoModelMappable {
  const UiSelectedCanvasPhotoModel({
    required this.canvasIndex,
    required this.photoIndex,
  });

  final int canvasIndex;
  final int photoIndex;
}

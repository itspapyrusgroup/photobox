// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'editing_viewmodel_state_model.dart';

class EditingViewmodelStateModelMapper
    extends ClassMapperBase<EditingViewmodelStateModel> {
  EditingViewmodelStateModelMapper._();

  static EditingViewmodelStateModelMapper? _instance;
  static EditingViewmodelStateModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = EditingViewmodelStateModelMapper._());
      PhotoFileModelMapper.ensureInitialized();
      CanvasModelMapper.ensureInitialized();
      UiModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'EditingViewmodelStateModel';

  static int _$sessionTimerSeconds(EditingViewmodelStateModel v) =>
      v.sessionTimerSeconds;
  static const Field<EditingViewmodelStateModel, int> _f$sessionTimerSeconds =
      Field('sessionTimerSeconds', _$sessionTimerSeconds);
  static int _$additionalSessionTimerSeconds(EditingViewmodelStateModel v) =>
      v.additionalSessionTimerSeconds;
  static const Field<EditingViewmodelStateModel, int>
      _f$additionalSessionTimerSeconds =
      Field('additionalSessionTimerSeconds', _$additionalSessionTimerSeconds);
  static int _$freeAdditionalSessionTimerSeconds(
          EditingViewmodelStateModel v) =>
      v.freeAdditionalSessionTimerSeconds;
  static const Field<EditingViewmodelStateModel, int>
      _f$freeAdditionalSessionTimerSeconds = Field(
          'freeAdditionalSessionTimerSeconds',
          _$freeAdditionalSessionTimerSeconds);
  static int _$remainingSessionSeconds(EditingViewmodelStateModel v) =>
      v.remainingSessionSeconds;
  static const Field<EditingViewmodelStateModel, int>
      _f$remainingSessionSeconds =
      Field('remainingSessionSeconds', _$remainingSessionSeconds);
  static List<PhotoFileModel> _$capturedPhotos(EditingViewmodelStateModel v) =>
      v.capturedPhotos;
  static const Field<EditingViewmodelStateModel, List<PhotoFileModel>>
      _f$capturedPhotos = Field('capturedPhotos', _$capturedPhotos);
  static List<int> _$selectedPhotoIndexes(EditingViewmodelStateModel v) =>
      v.selectedPhotoIndexes;
  static const Field<EditingViewmodelStateModel, List<int>>
      _f$selectedPhotoIndexes =
      Field('selectedPhotoIndexes', _$selectedPhotoIndexes);
  static Uint8List? _$selectedFilter(EditingViewmodelStateModel v) =>
      v.selectedFilter;
  static const Field<EditingViewmodelStateModel, Uint8List> _f$selectedFilter =
      Field('selectedFilter', _$selectedFilter, opt: true);
  static List<PhotoFileModel>? _$filteredSelectedPhotos(
          EditingViewmodelStateModel v) =>
      v.filteredSelectedPhotos;
  static const Field<EditingViewmodelStateModel, List<PhotoFileModel>>
      _f$filteredSelectedPhotos =
      Field('filteredSelectedPhotos', _$filteredSelectedPhotos, opt: true);
  static Map<Uint8List, List<PhotoFileModel>> _$cachedFilteredSelectedPhotos(
          EditingViewmodelStateModel v) =>
      v.cachedFilteredSelectedPhotos;
  static const Field<EditingViewmodelStateModel,
          Map<Uint8List, List<PhotoFileModel>>>
      _f$cachedFilteredSelectedPhotos =
      Field('cachedFilteredSelectedPhotos', _$cachedFilteredSelectedPhotos);
  static List<CanvasModel> _$canvases(EditingViewmodelStateModel v) =>
      v.canvases;
  static const Field<EditingViewmodelStateModel, List<CanvasModel>>
      _f$canvases = Field('canvases', _$canvases);
  static UiModel _$ui(EditingViewmodelStateModel v) => v.ui;
  static const Field<EditingViewmodelStateModel, UiModel> _f$ui =
      Field('ui', _$ui);

  @override
  final MappableFields<EditingViewmodelStateModel> fields = const {
    #sessionTimerSeconds: _f$sessionTimerSeconds,
    #additionalSessionTimerSeconds: _f$additionalSessionTimerSeconds,
    #freeAdditionalSessionTimerSeconds: _f$freeAdditionalSessionTimerSeconds,
    #remainingSessionSeconds: _f$remainingSessionSeconds,
    #capturedPhotos: _f$capturedPhotos,
    #selectedPhotoIndexes: _f$selectedPhotoIndexes,
    #selectedFilter: _f$selectedFilter,
    #filteredSelectedPhotos: _f$filteredSelectedPhotos,
    #cachedFilteredSelectedPhotos: _f$cachedFilteredSelectedPhotos,
    #canvases: _f$canvases,
    #ui: _f$ui,
  };

  static EditingViewmodelStateModel _instantiate(DecodingData data) {
    return EditingViewmodelStateModel(
        sessionTimerSeconds: data.dec(_f$sessionTimerSeconds),
        additionalSessionTimerSeconds:
            data.dec(_f$additionalSessionTimerSeconds),
        freeAdditionalSessionTimerSeconds:
            data.dec(_f$freeAdditionalSessionTimerSeconds),
        remainingSessionSeconds: data.dec(_f$remainingSessionSeconds),
        capturedPhotos: data.dec(_f$capturedPhotos),
        selectedPhotoIndexes: data.dec(_f$selectedPhotoIndexes),
        selectedFilter: data.dec(_f$selectedFilter),
        filteredSelectedPhotos: data.dec(_f$filteredSelectedPhotos),
        cachedFilteredSelectedPhotos: data.dec(_f$cachedFilteredSelectedPhotos),
        canvases: data.dec(_f$canvases),
        ui: data.dec(_f$ui));
  }

  @override
  final Function instantiate = _instantiate;

  static EditingViewmodelStateModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<EditingViewmodelStateModel>(map);
  }

  static EditingViewmodelStateModel fromJson(String json) {
    return ensureInitialized().decodeJson<EditingViewmodelStateModel>(json);
  }
}

mixin EditingViewmodelStateModelMappable {
  String toJson() {
    return EditingViewmodelStateModelMapper.ensureInitialized()
        .encodeJson<EditingViewmodelStateModel>(
            this as EditingViewmodelStateModel);
  }

  Map<String, dynamic> toMap() {
    return EditingViewmodelStateModelMapper.ensureInitialized()
        .encodeMap<EditingViewmodelStateModel>(
            this as EditingViewmodelStateModel);
  }

  EditingViewmodelStateModelCopyWith<EditingViewmodelStateModel,
          EditingViewmodelStateModel, EditingViewmodelStateModel>
      get copyWith => _EditingViewmodelStateModelCopyWithImpl(
          this as EditingViewmodelStateModel, $identity, $identity);
  @override
  String toString() {
    return EditingViewmodelStateModelMapper.ensureInitialized()
        .stringifyValue(this as EditingViewmodelStateModel);
  }

  @override
  bool operator ==(Object other) {
    return EditingViewmodelStateModelMapper.ensureInitialized()
        .equalsValue(this as EditingViewmodelStateModel, other);
  }

  @override
  int get hashCode {
    return EditingViewmodelStateModelMapper.ensureInitialized()
        .hashValue(this as EditingViewmodelStateModel);
  }
}

extension EditingViewmodelStateModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, EditingViewmodelStateModel, $Out> {
  EditingViewmodelStateModelCopyWith<$R, EditingViewmodelStateModel, $Out>
      get $asEditingViewmodelStateModel => $base
          .as((v, t, t2) => _EditingViewmodelStateModelCopyWithImpl(v, t, t2));
}

abstract class EditingViewmodelStateModelCopyWith<
    $R,
    $In extends EditingViewmodelStateModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, PhotoFileModel,
          PhotoFileModelCopyWith<$R, PhotoFileModel, PhotoFileModel>>
      get capturedPhotos;
  ListCopyWith<$R, int, ObjectCopyWith<$R, int, int>> get selectedPhotoIndexes;
  ListCopyWith<$R, PhotoFileModel,
          PhotoFileModelCopyWith<$R, PhotoFileModel, PhotoFileModel>>?
      get filteredSelectedPhotos;
  MapCopyWith<$R, Uint8List, List<PhotoFileModel>,
          ObjectCopyWith<$R, List<PhotoFileModel>, List<PhotoFileModel>>>
      get cachedFilteredSelectedPhotos;
  ListCopyWith<$R, CanvasModel,
      CanvasModelCopyWith<$R, CanvasModel, CanvasModel>> get canvases;
  UiModelCopyWith<$R, UiModel, UiModel> get ui;
  $R call(
      {int? sessionTimerSeconds,
      int? additionalSessionTimerSeconds,
      int? freeAdditionalSessionTimerSeconds,
      int? remainingSessionSeconds,
      List<PhotoFileModel>? capturedPhotos,
      List<int>? selectedPhotoIndexes,
      Uint8List? selectedFilter,
      List<PhotoFileModel>? filteredSelectedPhotos,
      Map<Uint8List, List<PhotoFileModel>>? cachedFilteredSelectedPhotos,
      List<CanvasModel>? canvases,
      UiModel? ui});
  EditingViewmodelStateModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _EditingViewmodelStateModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, EditingViewmodelStateModel, $Out>
    implements
        EditingViewmodelStateModelCopyWith<$R, EditingViewmodelStateModel,
            $Out> {
  _EditingViewmodelStateModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<EditingViewmodelStateModel> $mapper =
      EditingViewmodelStateModelMapper.ensureInitialized();
  @override
  ListCopyWith<$R, PhotoFileModel,
          PhotoFileModelCopyWith<$R, PhotoFileModel, PhotoFileModel>>
      get capturedPhotos => ListCopyWith($value.capturedPhotos,
          (v, t) => v.copyWith.$chain(t), (v) => call(capturedPhotos: v));
  @override
  ListCopyWith<$R, int, ObjectCopyWith<$R, int, int>>
      get selectedPhotoIndexes => ListCopyWith(
          $value.selectedPhotoIndexes,
          (v, t) => ObjectCopyWith(v, $identity, t),
          (v) => call(selectedPhotoIndexes: v));
  @override
  ListCopyWith<$R, PhotoFileModel,
          PhotoFileModelCopyWith<$R, PhotoFileModel, PhotoFileModel>>?
      get filteredSelectedPhotos => $value.filteredSelectedPhotos != null
          ? ListCopyWith(
              $value.filteredSelectedPhotos!,
              (v, t) => v.copyWith.$chain(t),
              (v) => call(filteredSelectedPhotos: v))
          : null;
  @override
  MapCopyWith<$R, Uint8List, List<PhotoFileModel>,
          ObjectCopyWith<$R, List<PhotoFileModel>, List<PhotoFileModel>>>
      get cachedFilteredSelectedPhotos => MapCopyWith(
          $value.cachedFilteredSelectedPhotos,
          (v, t) => ObjectCopyWith(v, $identity, t),
          (v) => call(cachedFilteredSelectedPhotos: v));
  @override
  ListCopyWith<$R, CanvasModel,
          CanvasModelCopyWith<$R, CanvasModel, CanvasModel>>
      get canvases => ListCopyWith($value.canvases,
          (v, t) => v.copyWith.$chain(t), (v) => call(canvases: v));
  @override
  UiModelCopyWith<$R, UiModel, UiModel> get ui =>
      $value.ui.copyWith.$chain((v) => call(ui: v));
  @override
  $R call(
          {int? sessionTimerSeconds,
          int? additionalSessionTimerSeconds,
          int? freeAdditionalSessionTimerSeconds,
          int? remainingSessionSeconds,
          List<PhotoFileModel>? capturedPhotos,
          List<int>? selectedPhotoIndexes,
          Object? selectedFilter = $none,
          Object? filteredSelectedPhotos = $none,
          Map<Uint8List, List<PhotoFileModel>>? cachedFilteredSelectedPhotos,
          List<CanvasModel>? canvases,
          UiModel? ui}) =>
      $apply(FieldCopyWithData({
        if (sessionTimerSeconds != null)
          #sessionTimerSeconds: sessionTimerSeconds,
        if (additionalSessionTimerSeconds != null)
          #additionalSessionTimerSeconds: additionalSessionTimerSeconds,
        if (freeAdditionalSessionTimerSeconds != null)
          #freeAdditionalSessionTimerSeconds: freeAdditionalSessionTimerSeconds,
        if (remainingSessionSeconds != null)
          #remainingSessionSeconds: remainingSessionSeconds,
        if (capturedPhotos != null) #capturedPhotos: capturedPhotos,
        if (selectedPhotoIndexes != null)
          #selectedPhotoIndexes: selectedPhotoIndexes,
        if (selectedFilter != $none) #selectedFilter: selectedFilter,
        if (filteredSelectedPhotos != $none)
          #filteredSelectedPhotos: filteredSelectedPhotos,
        if (cachedFilteredSelectedPhotos != null)
          #cachedFilteredSelectedPhotos: cachedFilteredSelectedPhotos,
        if (canvases != null) #canvases: canvases,
        if (ui != null) #ui: ui
      }));
  @override
  EditingViewmodelStateModel
      $make(CopyWithData data) =>
          EditingViewmodelStateModel(
              sessionTimerSeconds: data.get(#sessionTimerSeconds,
                  or: $value.sessionTimerSeconds),
              additionalSessionTimerSeconds: data.get(
                  #additionalSessionTimerSeconds,
                  or: $value.additionalSessionTimerSeconds),
              freeAdditionalSessionTimerSeconds: data.get(
                  #freeAdditionalSessionTimerSeconds,
                  or: $value.freeAdditionalSessionTimerSeconds),
              remainingSessionSeconds: data.get(#remainingSessionSeconds,
                  or: $value.remainingSessionSeconds),
              capturedPhotos:
                  data.get(#capturedPhotos, or: $value.capturedPhotos),
              selectedPhotoIndexes: data.get(#selectedPhotoIndexes,
                  or: $value.selectedPhotoIndexes),
              selectedFilter:
                  data.get(#selectedFilter, or: $value.selectedFilter),
              filteredSelectedPhotos: data.get(#filteredSelectedPhotos,
                  or: $value.filteredSelectedPhotos),
              cachedFilteredSelectedPhotos: data.get(
                  #cachedFilteredSelectedPhotos,
                  or: $value.cachedFilteredSelectedPhotos),
              canvases: data.get(#canvases, or: $value.canvases),
              ui: data.get(#ui, or: $value.ui));

  @override
  EditingViewmodelStateModelCopyWith<$R2, EditingViewmodelStateModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _EditingViewmodelStateModelCopyWithImpl($value, $cast, t);
}

class CanvasModelMapper extends ClassMapperBase<CanvasModel> {
  CanvasModelMapper._();

  static CanvasModelMapper? _instance;
  static CanvasModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CanvasModelMapper._());
      CanvasPhotoModelMapper.ensureInitialized();
      CanvasBackgroundModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'CanvasModel';

  static String _$id(CanvasModel v) => v.id;
  static const Field<CanvasModel, String> _f$id = Field('id', _$id);
  static Map<int, CanvasPhotoModel> _$photos(CanvasModel v) => v.photos;
  static const Field<CanvasModel, Map<int, CanvasPhotoModel>> _f$photos =
      Field('photos', _$photos);
  static LayoutModel _$layout(CanvasModel v) => v.layout;
  static const Field<CanvasModel, LayoutModel> _f$layout =
      Field('layout', _$layout);
  static CanvasBackgroundModel? _$background(CanvasModel v) => v.background;
  static const Field<CanvasModel, CanvasBackgroundModel> _f$background =
      Field('background', _$background, opt: true);
  static List<CanvasStickerModel> _$stickers(CanvasModel v) => v.stickers;
  static const Field<CanvasModel, List<CanvasStickerModel>> _f$stickers =
      Field('stickers', _$stickers);

  @override
  final MappableFields<CanvasModel> fields = const {
    #id: _f$id,
    #photos: _f$photos,
    #layout: _f$layout,
    #background: _f$background,
    #stickers: _f$stickers,
  };

  static CanvasModel _instantiate(DecodingData data) {
    return CanvasModel(
        id: data.dec(_f$id),
        photos: data.dec(_f$photos),
        layout: data.dec(_f$layout),
        background: data.dec(_f$background),
        stickers: data.dec(_f$stickers));
  }

  @override
  final Function instantiate = _instantiate;

  static CanvasModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CanvasModel>(map);
  }

  static CanvasModel fromJson(String json) {
    return ensureInitialized().decodeJson<CanvasModel>(json);
  }
}

mixin CanvasModelMappable {
  String toJson() {
    return CanvasModelMapper.ensureInitialized()
        .encodeJson<CanvasModel>(this as CanvasModel);
  }

  Map<String, dynamic> toMap() {
    return CanvasModelMapper.ensureInitialized()
        .encodeMap<CanvasModel>(this as CanvasModel);
  }

  CanvasModelCopyWith<CanvasModel, CanvasModel, CanvasModel> get copyWith =>
      _CanvasModelCopyWithImpl(this as CanvasModel, $identity, $identity);
  @override
  String toString() {
    return CanvasModelMapper.ensureInitialized()
        .stringifyValue(this as CanvasModel);
  }

  @override
  bool operator ==(Object other) {
    return CanvasModelMapper.ensureInitialized()
        .equalsValue(this as CanvasModel, other);
  }

  @override
  int get hashCode {
    return CanvasModelMapper.ensureInitialized().hashValue(this as CanvasModel);
  }
}

extension CanvasModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CanvasModel, $Out> {
  CanvasModelCopyWith<$R, CanvasModel, $Out> get $asCanvasModel =>
      $base.as((v, t, t2) => _CanvasModelCopyWithImpl(v, t, t2));
}

abstract class CanvasModelCopyWith<$R, $In extends CanvasModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  MapCopyWith<$R, int, CanvasPhotoModel,
          CanvasPhotoModelCopyWith<$R, CanvasPhotoModel, CanvasPhotoModel>>
      get photos;
  CanvasBackgroundModelCopyWith<$R, CanvasBackgroundModel,
      CanvasBackgroundModel>? get background;
  ListCopyWith<$R, CanvasStickerModel,
      ObjectCopyWith<$R, CanvasStickerModel, CanvasStickerModel>> get stickers;
  $R call(
      {String? id,
      Map<int, CanvasPhotoModel>? photos,
      LayoutModel? layout,
      CanvasBackgroundModel? background,
      List<CanvasStickerModel>? stickers});
  CanvasModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _CanvasModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CanvasModel, $Out>
    implements CanvasModelCopyWith<$R, CanvasModel, $Out> {
  _CanvasModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CanvasModel> $mapper =
      CanvasModelMapper.ensureInitialized();
  @override
  MapCopyWith<$R, int, CanvasPhotoModel,
          CanvasPhotoModelCopyWith<$R, CanvasPhotoModel, CanvasPhotoModel>>
      get photos => MapCopyWith($value.photos, (v, t) => v.copyWith.$chain(t),
          (v) => call(photos: v));
  @override
  CanvasBackgroundModelCopyWith<$R, CanvasBackgroundModel,
          CanvasBackgroundModel>?
      get background =>
          $value.background?.copyWith.$chain((v) => call(background: v));
  @override
  ListCopyWith<$R, CanvasStickerModel,
          ObjectCopyWith<$R, CanvasStickerModel, CanvasStickerModel>>
      get stickers => ListCopyWith($value.stickers,
          (v, t) => ObjectCopyWith(v, $identity, t), (v) => call(stickers: v));
  @override
  $R call(
          {String? id,
          Map<int, CanvasPhotoModel>? photos,
          LayoutModel? layout,
          Object? background = $none,
          List<CanvasStickerModel>? stickers}) =>
      $apply(FieldCopyWithData({
        if (id != null) #id: id,
        if (photos != null) #photos: photos,
        if (layout != null) #layout: layout,
        if (background != $none) #background: background,
        if (stickers != null) #stickers: stickers
      }));
  @override
  CanvasModel $make(CopyWithData data) => CanvasModel(
      id: data.get(#id, or: $value.id),
      photos: data.get(#photos, or: $value.photos),
      layout: data.get(#layout, or: $value.layout),
      background: data.get(#background, or: $value.background),
      stickers: data.get(#stickers, or: $value.stickers));

  @override
  CanvasModelCopyWith<$R2, CanvasModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _CanvasModelCopyWithImpl($value, $cast, t);
}

class CanvasPhotoModelMapper extends ClassMapperBase<CanvasPhotoModel> {
  CanvasPhotoModelMapper._();

  static CanvasPhotoModelMapper? _instance;
  static CanvasPhotoModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CanvasPhotoModelMapper._());
      CanvasPhotoSettingsModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'CanvasPhotoModel';

  static int _$id(CanvasPhotoModel v) => v.id;
  static const Field<CanvasPhotoModel, int> _f$id = Field('id', _$id);
  static Uint8List _$imageByte(CanvasPhotoModel v) => v.imageByte;
  static const Field<CanvasPhotoModel, Uint8List> _f$imageByte =
      Field('imageByte', _$imageByte);
  static CanvasPhotoSettingsModel _$settings(CanvasPhotoModel v) => v.settings;
  static const Field<CanvasPhotoModel, CanvasPhotoSettingsModel> _f$settings =
      Field('settings', _$settings);

  @override
  final MappableFields<CanvasPhotoModel> fields = const {
    #id: _f$id,
    #imageByte: _f$imageByte,
    #settings: _f$settings,
  };

  static CanvasPhotoModel _instantiate(DecodingData data) {
    return CanvasPhotoModel(
        id: data.dec(_f$id),
        imageByte: data.dec(_f$imageByte),
        settings: data.dec(_f$settings));
  }

  @override
  final Function instantiate = _instantiate;

  static CanvasPhotoModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CanvasPhotoModel>(map);
  }

  static CanvasPhotoModel fromJson(String json) {
    return ensureInitialized().decodeJson<CanvasPhotoModel>(json);
  }
}

mixin CanvasPhotoModelMappable {
  String toJson() {
    return CanvasPhotoModelMapper.ensureInitialized()
        .encodeJson<CanvasPhotoModel>(this as CanvasPhotoModel);
  }

  Map<String, dynamic> toMap() {
    return CanvasPhotoModelMapper.ensureInitialized()
        .encodeMap<CanvasPhotoModel>(this as CanvasPhotoModel);
  }

  CanvasPhotoModelCopyWith<CanvasPhotoModel, CanvasPhotoModel, CanvasPhotoModel>
      get copyWith => _CanvasPhotoModelCopyWithImpl(
          this as CanvasPhotoModel, $identity, $identity);
  @override
  String toString() {
    return CanvasPhotoModelMapper.ensureInitialized()
        .stringifyValue(this as CanvasPhotoModel);
  }

  @override
  bool operator ==(Object other) {
    return CanvasPhotoModelMapper.ensureInitialized()
        .equalsValue(this as CanvasPhotoModel, other);
  }

  @override
  int get hashCode {
    return CanvasPhotoModelMapper.ensureInitialized()
        .hashValue(this as CanvasPhotoModel);
  }
}

extension CanvasPhotoModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CanvasPhotoModel, $Out> {
  CanvasPhotoModelCopyWith<$R, CanvasPhotoModel, $Out>
      get $asCanvasPhotoModel =>
          $base.as((v, t, t2) => _CanvasPhotoModelCopyWithImpl(v, t, t2));
}

abstract class CanvasPhotoModelCopyWith<$R, $In extends CanvasPhotoModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  CanvasPhotoSettingsModelCopyWith<$R, CanvasPhotoSettingsModel,
      CanvasPhotoSettingsModel> get settings;
  $R call({int? id, Uint8List? imageByte, CanvasPhotoSettingsModel? settings});
  CanvasPhotoModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _CanvasPhotoModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CanvasPhotoModel, $Out>
    implements CanvasPhotoModelCopyWith<$R, CanvasPhotoModel, $Out> {
  _CanvasPhotoModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CanvasPhotoModel> $mapper =
      CanvasPhotoModelMapper.ensureInitialized();
  @override
  CanvasPhotoSettingsModelCopyWith<$R, CanvasPhotoSettingsModel,
          CanvasPhotoSettingsModel>
      get settings => $value.settings.copyWith.$chain((v) => call(settings: v));
  @override
  $R call(
          {int? id,
          Uint8List? imageByte,
          CanvasPhotoSettingsModel? settings}) =>
      $apply(FieldCopyWithData({
        if (id != null) #id: id,
        if (imageByte != null) #imageByte: imageByte,
        if (settings != null) #settings: settings
      }));
  @override
  CanvasPhotoModel $make(CopyWithData data) => CanvasPhotoModel(
      id: data.get(#id, or: $value.id),
      imageByte: data.get(#imageByte, or: $value.imageByte),
      settings: data.get(#settings, or: $value.settings));

  @override
  CanvasPhotoModelCopyWith<$R2, CanvasPhotoModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _CanvasPhotoModelCopyWithImpl($value, $cast, t);
}

class CanvasPhotoSettingsModelMapper
    extends ClassMapperBase<CanvasPhotoSettingsModel> {
  CanvasPhotoSettingsModelMapper._();

  static CanvasPhotoSettingsModelMapper? _instance;
  static CanvasPhotoSettingsModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = CanvasPhotoSettingsModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'CanvasPhotoSettingsModel';

  static double _$scale(CanvasPhotoSettingsModel v) => v.scale;
  static const Field<CanvasPhotoSettingsModel, double> _f$scale =
      Field('scale', _$scale, opt: true, def: 1.0);
  static double _$rotation(CanvasPhotoSettingsModel v) => v.rotation;
  static const Field<CanvasPhotoSettingsModel, double> _f$rotation =
      Field('rotation', _$rotation, opt: true, def: 0.0);
  static Offset _$offset(CanvasPhotoSettingsModel v) => v.offset;
  static const Field<CanvasPhotoSettingsModel, Offset> _f$offset =
      Field('offset', _$offset, opt: true, def: Offset.zero);

  @override
  final MappableFields<CanvasPhotoSettingsModel> fields = const {
    #scale: _f$scale,
    #rotation: _f$rotation,
    #offset: _f$offset,
  };

  static CanvasPhotoSettingsModel _instantiate(DecodingData data) {
    return CanvasPhotoSettingsModel(
        scale: data.dec(_f$scale),
        rotation: data.dec(_f$rotation),
        offset: data.dec(_f$offset));
  }

  @override
  final Function instantiate = _instantiate;

  static CanvasPhotoSettingsModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CanvasPhotoSettingsModel>(map);
  }

  static CanvasPhotoSettingsModel fromJson(String json) {
    return ensureInitialized().decodeJson<CanvasPhotoSettingsModel>(json);
  }
}

mixin CanvasPhotoSettingsModelMappable {
  String toJson() {
    return CanvasPhotoSettingsModelMapper.ensureInitialized()
        .encodeJson<CanvasPhotoSettingsModel>(this as CanvasPhotoSettingsModel);
  }

  Map<String, dynamic> toMap() {
    return CanvasPhotoSettingsModelMapper.ensureInitialized()
        .encodeMap<CanvasPhotoSettingsModel>(this as CanvasPhotoSettingsModel);
  }

  CanvasPhotoSettingsModelCopyWith<CanvasPhotoSettingsModel,
          CanvasPhotoSettingsModel, CanvasPhotoSettingsModel>
      get copyWith => _CanvasPhotoSettingsModelCopyWithImpl(
          this as CanvasPhotoSettingsModel, $identity, $identity);
  @override
  String toString() {
    return CanvasPhotoSettingsModelMapper.ensureInitialized()
        .stringifyValue(this as CanvasPhotoSettingsModel);
  }

  @override
  bool operator ==(Object other) {
    return CanvasPhotoSettingsModelMapper.ensureInitialized()
        .equalsValue(this as CanvasPhotoSettingsModel, other);
  }

  @override
  int get hashCode {
    return CanvasPhotoSettingsModelMapper.ensureInitialized()
        .hashValue(this as CanvasPhotoSettingsModel);
  }
}

extension CanvasPhotoSettingsModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CanvasPhotoSettingsModel, $Out> {
  CanvasPhotoSettingsModelCopyWith<$R, CanvasPhotoSettingsModel, $Out>
      get $asCanvasPhotoSettingsModel => $base
          .as((v, t, t2) => _CanvasPhotoSettingsModelCopyWithImpl(v, t, t2));
}

abstract class CanvasPhotoSettingsModelCopyWith<
    $R,
    $In extends CanvasPhotoSettingsModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call({double? scale, double? rotation, Offset? offset});
  CanvasPhotoSettingsModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _CanvasPhotoSettingsModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CanvasPhotoSettingsModel, $Out>
    implements
        CanvasPhotoSettingsModelCopyWith<$R, CanvasPhotoSettingsModel, $Out> {
  _CanvasPhotoSettingsModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CanvasPhotoSettingsModel> $mapper =
      CanvasPhotoSettingsModelMapper.ensureInitialized();
  @override
  $R call({double? scale, double? rotation, Offset? offset}) =>
      $apply(FieldCopyWithData({
        if (scale != null) #scale: scale,
        if (rotation != null) #rotation: rotation,
        if (offset != null) #offset: offset
      }));
  @override
  CanvasPhotoSettingsModel $make(CopyWithData data) => CanvasPhotoSettingsModel(
      scale: data.get(#scale, or: $value.scale),
      rotation: data.get(#rotation, or: $value.rotation),
      offset: data.get(#offset, or: $value.offset));

  @override
  CanvasPhotoSettingsModelCopyWith<$R2, CanvasPhotoSettingsModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _CanvasPhotoSettingsModelCopyWithImpl($value, $cast, t);
}

class CanvasBackgroundModelMapper
    extends ClassMapperBase<CanvasBackgroundModel> {
  CanvasBackgroundModelMapper._();

  static CanvasBackgroundModelMapper? _instance;
  static CanvasBackgroundModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CanvasBackgroundModelMapper._());
      LayoutBackgroundModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'CanvasBackgroundModel';

  static LayoutBackgroundModel _$layoutBackground(CanvasBackgroundModel v) =>
      v.layoutBackground;
  static const Field<CanvasBackgroundModel, LayoutBackgroundModel>
      _f$layoutBackground = Field('layoutBackground', _$layoutBackground);
  static Uint8List _$imageByte(CanvasBackgroundModel v) => v.imageByte;
  static const Field<CanvasBackgroundModel, Uint8List> _f$imageByte =
      Field('imageByte', _$imageByte);

  @override
  final MappableFields<CanvasBackgroundModel> fields = const {
    #layoutBackground: _f$layoutBackground,
    #imageByte: _f$imageByte,
  };

  static CanvasBackgroundModel _instantiate(DecodingData data) {
    return CanvasBackgroundModel(
        layoutBackground: data.dec(_f$layoutBackground),
        imageByte: data.dec(_f$imageByte));
  }

  @override
  final Function instantiate = _instantiate;

  static CanvasBackgroundModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CanvasBackgroundModel>(map);
  }

  static CanvasBackgroundModel fromJson(String json) {
    return ensureInitialized().decodeJson<CanvasBackgroundModel>(json);
  }
}

mixin CanvasBackgroundModelMappable {
  String toJson() {
    return CanvasBackgroundModelMapper.ensureInitialized()
        .encodeJson<CanvasBackgroundModel>(this as CanvasBackgroundModel);
  }

  Map<String, dynamic> toMap() {
    return CanvasBackgroundModelMapper.ensureInitialized()
        .encodeMap<CanvasBackgroundModel>(this as CanvasBackgroundModel);
  }

  CanvasBackgroundModelCopyWith<CanvasBackgroundModel, CanvasBackgroundModel,
          CanvasBackgroundModel>
      get copyWith => _CanvasBackgroundModelCopyWithImpl(
          this as CanvasBackgroundModel, $identity, $identity);
  @override
  String toString() {
    return CanvasBackgroundModelMapper.ensureInitialized()
        .stringifyValue(this as CanvasBackgroundModel);
  }

  @override
  bool operator ==(Object other) {
    return CanvasBackgroundModelMapper.ensureInitialized()
        .equalsValue(this as CanvasBackgroundModel, other);
  }

  @override
  int get hashCode {
    return CanvasBackgroundModelMapper.ensureInitialized()
        .hashValue(this as CanvasBackgroundModel);
  }
}

extension CanvasBackgroundModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CanvasBackgroundModel, $Out> {
  CanvasBackgroundModelCopyWith<$R, CanvasBackgroundModel, $Out>
      get $asCanvasBackgroundModel =>
          $base.as((v, t, t2) => _CanvasBackgroundModelCopyWithImpl(v, t, t2));
}

abstract class CanvasBackgroundModelCopyWith<
    $R,
    $In extends CanvasBackgroundModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  LayoutBackgroundModelCopyWith<$R, LayoutBackgroundModel,
      LayoutBackgroundModel> get layoutBackground;
  $R call({LayoutBackgroundModel? layoutBackground, Uint8List? imageByte});
  CanvasBackgroundModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _CanvasBackgroundModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CanvasBackgroundModel, $Out>
    implements CanvasBackgroundModelCopyWith<$R, CanvasBackgroundModel, $Out> {
  _CanvasBackgroundModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CanvasBackgroundModel> $mapper =
      CanvasBackgroundModelMapper.ensureInitialized();
  @override
  LayoutBackgroundModelCopyWith<$R, LayoutBackgroundModel,
          LayoutBackgroundModel>
      get layoutBackground => $value.layoutBackground.copyWith
          .$chain((v) => call(layoutBackground: v));
  @override
  $R call({LayoutBackgroundModel? layoutBackground, Uint8List? imageByte}) =>
      $apply(FieldCopyWithData({
        if (layoutBackground != null) #layoutBackground: layoutBackground,
        if (imageByte != null) #imageByte: imageByte
      }));
  @override
  CanvasBackgroundModel $make(CopyWithData data) => CanvasBackgroundModel(
      layoutBackground:
          data.get(#layoutBackground, or: $value.layoutBackground),
      imageByte: data.get(#imageByte, or: $value.imageByte));

  @override
  CanvasBackgroundModelCopyWith<$R2, CanvasBackgroundModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _CanvasBackgroundModelCopyWithImpl($value, $cast, t);
}

class UiModelMapper extends ClassMapperBase<UiModel> {
  UiModelMapper._();

  static UiModelMapper? _instance;
  static UiModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = UiModelMapper._());
      UiSelectedCanvasPhotoModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'UiModel';

  static int _$selectedCanvasIndex(UiModel v) => v.selectedCanvasIndex;
  static const Field<UiModel, int> _f$selectedCanvasIndex =
      Field('selectedCanvasIndex', _$selectedCanvasIndex, opt: true, def: 0);
  static int _$selectedFilterCategoryId(UiModel v) =>
      v.selectedFilterCategoryId;
  static const Field<UiModel, int> _f$selectedFilterCategoryId = Field(
      'selectedFilterCategoryId', _$selectedFilterCategoryId,
      opt: true, def: 0);
  static int _$selectedFilterId(UiModel v) => v.selectedFilterId;
  static const Field<UiModel, int> _f$selectedFilterId =
      Field('selectedFilterId', _$selectedFilterId, opt: true, def: 0);
  static int _$selectedBackgroundCategoryId(UiModel v) =>
      v.selectedBackgroundCategoryId;
  static const Field<UiModel, int> _f$selectedBackgroundCategoryId = Field(
      'selectedBackgroundCategoryId', _$selectedBackgroundCategoryId,
      opt: true, def: 0);
  static int _$selectedStickerCategoryId(UiModel v) =>
      v.selectedStickerCategoryId;
  static const Field<UiModel, int> _f$selectedStickerCategoryId = Field(
      'selectedStickerCategoryId', _$selectedStickerCategoryId,
      opt: true, def: 0);
  static UiSelectedCanvasPhotoModel? _$selectedCanvasPhoto(UiModel v) =>
      v.selectedCanvasPhoto;
  static const Field<UiModel, UiSelectedCanvasPhotoModel>
      _f$selectedCanvasPhoto =
      Field('selectedCanvasPhoto', _$selectedCanvasPhoto, opt: true);
  static Offset? _$selectedStickerDragPosition(UiModel v) =>
      v.selectedStickerDragPosition;
  static const Field<UiModel, Offset> _f$selectedStickerDragPosition = Field(
      'selectedStickerDragPosition', _$selectedStickerDragPosition,
      opt: true);

  @override
  final MappableFields<UiModel> fields = const {
    #selectedCanvasIndex: _f$selectedCanvasIndex,
    #selectedFilterCategoryId: _f$selectedFilterCategoryId,
    #selectedFilterId: _f$selectedFilterId,
    #selectedBackgroundCategoryId: _f$selectedBackgroundCategoryId,
    #selectedStickerCategoryId: _f$selectedStickerCategoryId,
    #selectedCanvasPhoto: _f$selectedCanvasPhoto,
    #selectedStickerDragPosition: _f$selectedStickerDragPosition,
  };

  static UiModel _instantiate(DecodingData data) {
    return UiModel(
        selectedCanvasIndex: data.dec(_f$selectedCanvasIndex),
        selectedFilterCategoryId: data.dec(_f$selectedFilterCategoryId),
        selectedFilterId: data.dec(_f$selectedFilterId),
        selectedBackgroundCategoryId: data.dec(_f$selectedBackgroundCategoryId),
        selectedStickerCategoryId: data.dec(_f$selectedStickerCategoryId),
        selectedCanvasPhoto: data.dec(_f$selectedCanvasPhoto),
        selectedStickerDragPosition: data.dec(_f$selectedStickerDragPosition));
  }

  @override
  final Function instantiate = _instantiate;

  static UiModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<UiModel>(map);
  }

  static UiModel fromJson(String json) {
    return ensureInitialized().decodeJson<UiModel>(json);
  }
}

mixin UiModelMappable {
  String toJson() {
    return UiModelMapper.ensureInitialized()
        .encodeJson<UiModel>(this as UiModel);
  }

  Map<String, dynamic> toMap() {
    return UiModelMapper.ensureInitialized()
        .encodeMap<UiModel>(this as UiModel);
  }

  UiModelCopyWith<UiModel, UiModel, UiModel> get copyWith =>
      _UiModelCopyWithImpl(this as UiModel, $identity, $identity);
  @override
  String toString() {
    return UiModelMapper.ensureInitialized().stringifyValue(this as UiModel);
  }

  @override
  bool operator ==(Object other) {
    return UiModelMapper.ensureInitialized()
        .equalsValue(this as UiModel, other);
  }

  @override
  int get hashCode {
    return UiModelMapper.ensureInitialized().hashValue(this as UiModel);
  }
}

extension UiModelValueCopy<$R, $Out> on ObjectCopyWith<$R, UiModel, $Out> {
  UiModelCopyWith<$R, UiModel, $Out> get $asUiModel =>
      $base.as((v, t, t2) => _UiModelCopyWithImpl(v, t, t2));
}

abstract class UiModelCopyWith<$R, $In extends UiModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  UiSelectedCanvasPhotoModelCopyWith<$R, UiSelectedCanvasPhotoModel,
      UiSelectedCanvasPhotoModel>? get selectedCanvasPhoto;
  $R call(
      {int? selectedCanvasIndex,
      int? selectedFilterCategoryId,
      int? selectedFilterId,
      int? selectedBackgroundCategoryId,
      int? selectedStickerCategoryId,
      UiSelectedCanvasPhotoModel? selectedCanvasPhoto,
      Offset? selectedStickerDragPosition});
  UiModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _UiModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, UiModel, $Out>
    implements UiModelCopyWith<$R, UiModel, $Out> {
  _UiModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<UiModel> $mapper =
      UiModelMapper.ensureInitialized();
  @override
  UiSelectedCanvasPhotoModelCopyWith<$R, UiSelectedCanvasPhotoModel,
          UiSelectedCanvasPhotoModel>?
      get selectedCanvasPhoto => $value.selectedCanvasPhoto?.copyWith
          .$chain((v) => call(selectedCanvasPhoto: v));
  @override
  $R call(
          {int? selectedCanvasIndex,
          int? selectedFilterCategoryId,
          int? selectedFilterId,
          int? selectedBackgroundCategoryId,
          int? selectedStickerCategoryId,
          Object? selectedCanvasPhoto = $none,
          Object? selectedStickerDragPosition = $none}) =>
      $apply(FieldCopyWithData({
        if (selectedCanvasIndex != null)
          #selectedCanvasIndex: selectedCanvasIndex,
        if (selectedFilterCategoryId != null)
          #selectedFilterCategoryId: selectedFilterCategoryId,
        if (selectedFilterId != null) #selectedFilterId: selectedFilterId,
        if (selectedBackgroundCategoryId != null)
          #selectedBackgroundCategoryId: selectedBackgroundCategoryId,
        if (selectedStickerCategoryId != null)
          #selectedStickerCategoryId: selectedStickerCategoryId,
        if (selectedCanvasPhoto != $none)
          #selectedCanvasPhoto: selectedCanvasPhoto,
        if (selectedStickerDragPosition != $none)
          #selectedStickerDragPosition: selectedStickerDragPosition
      }));
  @override
  UiModel $make(CopyWithData data) => UiModel(
      selectedCanvasIndex:
          data.get(#selectedCanvasIndex, or: $value.selectedCanvasIndex),
      selectedFilterCategoryId: data.get(#selectedFilterCategoryId,
          or: $value.selectedFilterCategoryId),
      selectedFilterId:
          data.get(#selectedFilterId, or: $value.selectedFilterId),
      selectedBackgroundCategoryId: data.get(#selectedBackgroundCategoryId,
          or: $value.selectedBackgroundCategoryId),
      selectedStickerCategoryId: data.get(#selectedStickerCategoryId,
          or: $value.selectedStickerCategoryId),
      selectedCanvasPhoto:
          data.get(#selectedCanvasPhoto, or: $value.selectedCanvasPhoto),
      selectedStickerDragPosition: data.get(#selectedStickerDragPosition,
          or: $value.selectedStickerDragPosition));

  @override
  UiModelCopyWith<$R2, UiModel, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _UiModelCopyWithImpl($value, $cast, t);
}

class UiSelectedCanvasPhotoModelMapper
    extends ClassMapperBase<UiSelectedCanvasPhotoModel> {
  UiSelectedCanvasPhotoModelMapper._();

  static UiSelectedCanvasPhotoModelMapper? _instance;
  static UiSelectedCanvasPhotoModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = UiSelectedCanvasPhotoModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'UiSelectedCanvasPhotoModel';

  static int _$canvasIndex(UiSelectedCanvasPhotoModel v) => v.canvasIndex;
  static const Field<UiSelectedCanvasPhotoModel, int> _f$canvasIndex =
      Field('canvasIndex', _$canvasIndex);
  static int _$photoIndex(UiSelectedCanvasPhotoModel v) => v.photoIndex;
  static const Field<UiSelectedCanvasPhotoModel, int> _f$photoIndex =
      Field('photoIndex', _$photoIndex);

  @override
  final MappableFields<UiSelectedCanvasPhotoModel> fields = const {
    #canvasIndex: _f$canvasIndex,
    #photoIndex: _f$photoIndex,
  };

  static UiSelectedCanvasPhotoModel _instantiate(DecodingData data) {
    return UiSelectedCanvasPhotoModel(
        canvasIndex: data.dec(_f$canvasIndex),
        photoIndex: data.dec(_f$photoIndex));
  }

  @override
  final Function instantiate = _instantiate;

  static UiSelectedCanvasPhotoModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<UiSelectedCanvasPhotoModel>(map);
  }

  static UiSelectedCanvasPhotoModel fromJson(String json) {
    return ensureInitialized().decodeJson<UiSelectedCanvasPhotoModel>(json);
  }
}

mixin UiSelectedCanvasPhotoModelMappable {
  String toJson() {
    return UiSelectedCanvasPhotoModelMapper.ensureInitialized()
        .encodeJson<UiSelectedCanvasPhotoModel>(
            this as UiSelectedCanvasPhotoModel);
  }

  Map<String, dynamic> toMap() {
    return UiSelectedCanvasPhotoModelMapper.ensureInitialized()
        .encodeMap<UiSelectedCanvasPhotoModel>(
            this as UiSelectedCanvasPhotoModel);
  }

  UiSelectedCanvasPhotoModelCopyWith<UiSelectedCanvasPhotoModel,
          UiSelectedCanvasPhotoModel, UiSelectedCanvasPhotoModel>
      get copyWith => _UiSelectedCanvasPhotoModelCopyWithImpl(
          this as UiSelectedCanvasPhotoModel, $identity, $identity);
  @override
  String toString() {
    return UiSelectedCanvasPhotoModelMapper.ensureInitialized()
        .stringifyValue(this as UiSelectedCanvasPhotoModel);
  }

  @override
  bool operator ==(Object other) {
    return UiSelectedCanvasPhotoModelMapper.ensureInitialized()
        .equalsValue(this as UiSelectedCanvasPhotoModel, other);
  }

  @override
  int get hashCode {
    return UiSelectedCanvasPhotoModelMapper.ensureInitialized()
        .hashValue(this as UiSelectedCanvasPhotoModel);
  }
}

extension UiSelectedCanvasPhotoModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, UiSelectedCanvasPhotoModel, $Out> {
  UiSelectedCanvasPhotoModelCopyWith<$R, UiSelectedCanvasPhotoModel, $Out>
      get $asUiSelectedCanvasPhotoModel => $base
          .as((v, t, t2) => _UiSelectedCanvasPhotoModelCopyWithImpl(v, t, t2));
}

abstract class UiSelectedCanvasPhotoModelCopyWith<
    $R,
    $In extends UiSelectedCanvasPhotoModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? canvasIndex, int? photoIndex});
  UiSelectedCanvasPhotoModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _UiSelectedCanvasPhotoModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, UiSelectedCanvasPhotoModel, $Out>
    implements
        UiSelectedCanvasPhotoModelCopyWith<$R, UiSelectedCanvasPhotoModel,
            $Out> {
  _UiSelectedCanvasPhotoModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<UiSelectedCanvasPhotoModel> $mapper =
      UiSelectedCanvasPhotoModelMapper.ensureInitialized();
  @override
  $R call({int? canvasIndex, int? photoIndex}) => $apply(FieldCopyWithData({
        if (canvasIndex != null) #canvasIndex: canvasIndex,
        if (photoIndex != null) #photoIndex: photoIndex
      }));
  @override
  UiSelectedCanvasPhotoModel $make(CopyWithData data) =>
      UiSelectedCanvasPhotoModel(
          canvasIndex: data.get(#canvasIndex, or: $value.canvasIndex),
          photoIndex: data.get(#photoIndex, or: $value.photoIndex));

  @override
  UiSelectedCanvasPhotoModelCopyWith<$R2, UiSelectedCanvasPhotoModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _UiSelectedCanvasPhotoModelCopyWithImpl($value, $cast, t);
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'layout_background_model.dart';

class BackgroundPositionMapper extends EnumMapper<BackgroundPosition> {
  BackgroundPositionMapper._();

  static BackgroundPositionMapper? _instance;
  static BackgroundPositionMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = BackgroundPositionMapper._());
    }
    return _instance!;
  }

  static BackgroundPosition fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  BackgroundPosition decode(dynamic value) {
    switch (value) {
      case 'front':
        return BackgroundPosition.front;
      case 'back':
        return BackgroundPosition.back;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(BackgroundPosition self) {
    switch (self) {
      case BackgroundPosition.front:
        return 'front';
      case BackgroundPosition.back:
        return 'back';
    }
  }
}

extension BackgroundPositionMapperExtension on BackgroundPosition {
  String toValue() {
    BackgroundPositionMapper.ensureInitialized();
    return MapperContainer.globals.toValue<BackgroundPosition>(this) as String;
  }
}

class LayoutBackgroundModelMapper
    extends ClassMapperBase<LayoutBackgroundModel> {
  LayoutBackgroundModelMapper._();

  static LayoutBackgroundModelMapper? _instance;
  static LayoutBackgroundModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = LayoutBackgroundModelMapper._());
      BackgroundPositionMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'LayoutBackgroundModel';

  static int _$backgroundCategoryId(LayoutBackgroundModel v) =>
      v.backgroundCategoryId;
  static const Field<LayoutBackgroundModel, int> _f$backgroundCategoryId =
      Field('backgroundCategoryId', _$backgroundCategoryId,
          key: 'background_category_id');
  static int _$backgroundId(LayoutBackgroundModel v) => v.backgroundId;
  static const Field<LayoutBackgroundModel, int> _f$backgroundId =
      Field('backgroundId', _$backgroundId, key: 'background_id');
  static String _$backgroundName(LayoutBackgroundModel v) => v.backgroundName;
  static const Field<LayoutBackgroundModel, String> _f$backgroundName =
      Field('backgroundName', _$backgroundName, key: 'background_name');
  static BackgroundPosition _$backgroundPosition(LayoutBackgroundModel v) =>
      v.backgroundPosition;
  static const Field<LayoutBackgroundModel, BackgroundPosition>
      _f$backgroundPosition = Field('backgroundPosition', _$backgroundPosition,
          key: 'background_position');
  static String _$categoryName(LayoutBackgroundModel v) => v.categoryName;
  static const Field<LayoutBackgroundModel, String> _f$categoryName =
      Field('categoryName', _$categoryName, key: 'category_name');
  static String _$imageUrl(LayoutBackgroundModel v) => v.imageUrl;
  static const Field<LayoutBackgroundModel, String> _f$imageUrl =
      Field('imageUrl', _$imageUrl, key: 'image_url');
  static String _$layoutBackgroundId(LayoutBackgroundModel v) =>
      v.layoutBackgroundId;
  static const Field<LayoutBackgroundModel, String> _f$layoutBackgroundId =
      Field('layoutBackgroundId', _$layoutBackgroundId,
          key: 'layout_background_id');

  @override
  final MappableFields<LayoutBackgroundModel> fields = const {
    #backgroundCategoryId: _f$backgroundCategoryId,
    #backgroundId: _f$backgroundId,
    #backgroundName: _f$backgroundName,
    #backgroundPosition: _f$backgroundPosition,
    #categoryName: _f$categoryName,
    #imageUrl: _f$imageUrl,
    #layoutBackgroundId: _f$layoutBackgroundId,
  };

  static LayoutBackgroundModel _instantiate(DecodingData data) {
    return LayoutBackgroundModel(
        backgroundCategoryId: data.dec(_f$backgroundCategoryId),
        backgroundId: data.dec(_f$backgroundId),
        backgroundName: data.dec(_f$backgroundName),
        backgroundPosition: data.dec(_f$backgroundPosition),
        categoryName: data.dec(_f$categoryName),
        imageUrl: data.dec(_f$imageUrl),
        layoutBackgroundId: data.dec(_f$layoutBackgroundId));
  }

  @override
  final Function instantiate = _instantiate;

  static LayoutBackgroundModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<LayoutBackgroundModel>(map);
  }

  static LayoutBackgroundModel fromJson(String json) {
    return ensureInitialized().decodeJson<LayoutBackgroundModel>(json);
  }
}

mixin LayoutBackgroundModelMappable {
  String toJson() {
    return LayoutBackgroundModelMapper.ensureInitialized()
        .encodeJson<LayoutBackgroundModel>(this as LayoutBackgroundModel);
  }

  Map<String, dynamic> toMap() {
    return LayoutBackgroundModelMapper.ensureInitialized()
        .encodeMap<LayoutBackgroundModel>(this as LayoutBackgroundModel);
  }

  LayoutBackgroundModelCopyWith<LayoutBackgroundModel, LayoutBackgroundModel,
          LayoutBackgroundModel>
      get copyWith => _LayoutBackgroundModelCopyWithImpl(
          this as LayoutBackgroundModel, $identity, $identity);
  @override
  String toString() {
    return LayoutBackgroundModelMapper.ensureInitialized()
        .stringifyValue(this as LayoutBackgroundModel);
  }

  @override
  bool operator ==(Object other) {
    return LayoutBackgroundModelMapper.ensureInitialized()
        .equalsValue(this as LayoutBackgroundModel, other);
  }

  @override
  int get hashCode {
    return LayoutBackgroundModelMapper.ensureInitialized()
        .hashValue(this as LayoutBackgroundModel);
  }
}

extension LayoutBackgroundModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, LayoutBackgroundModel, $Out> {
  LayoutBackgroundModelCopyWith<$R, LayoutBackgroundModel, $Out>
      get $asLayoutBackgroundModel =>
          $base.as((v, t, t2) => _LayoutBackgroundModelCopyWithImpl(v, t, t2));
}

abstract class LayoutBackgroundModelCopyWith<
    $R,
    $In extends LayoutBackgroundModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {int? backgroundCategoryId,
      int? backgroundId,
      String? backgroundName,
      BackgroundPosition? backgroundPosition,
      String? categoryName,
      String? imageUrl,
      String? layoutBackgroundId});
  LayoutBackgroundModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _LayoutBackgroundModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, LayoutBackgroundModel, $Out>
    implements LayoutBackgroundModelCopyWith<$R, LayoutBackgroundModel, $Out> {
  _LayoutBackgroundModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<LayoutBackgroundModel> $mapper =
      LayoutBackgroundModelMapper.ensureInitialized();
  @override
  $R call(
          {int? backgroundCategoryId,
          int? backgroundId,
          String? backgroundName,
          BackgroundPosition? backgroundPosition,
          String? categoryName,
          String? imageUrl,
          String? layoutBackgroundId}) =>
      $apply(FieldCopyWithData({
        if (backgroundCategoryId != null)
          #backgroundCategoryId: backgroundCategoryId,
        if (backgroundId != null) #backgroundId: backgroundId,
        if (backgroundName != null) #backgroundName: backgroundName,
        if (backgroundPosition != null) #backgroundPosition: backgroundPosition,
        if (categoryName != null) #categoryName: categoryName,
        if (imageUrl != null) #imageUrl: imageUrl,
        if (layoutBackgroundId != null) #layoutBackgroundId: layoutBackgroundId
      }));
  @override
  LayoutBackgroundModel $make(CopyWithData data) => LayoutBackgroundModel(
      backgroundCategoryId:
          data.get(#backgroundCategoryId, or: $value.backgroundCategoryId),
      backgroundId: data.get(#backgroundId, or: $value.backgroundId),
      backgroundName: data.get(#backgroundName, or: $value.backgroundName),
      backgroundPosition:
          data.get(#backgroundPosition, or: $value.backgroundPosition),
      categoryName: data.get(#categoryName, or: $value.categoryName),
      imageUrl: data.get(#imageUrl, or: $value.imageUrl),
      layoutBackgroundId:
          data.get(#layoutBackgroundId, or: $value.layoutBackgroundId));

  @override
  LayoutBackgroundModelCopyWith<$R2, LayoutBackgroundModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _LayoutBackgroundModelCopyWithImpl($value, $cast, t);
}

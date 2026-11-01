// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'sticker_category_model.dart';

class StickerCategoryModelMapper extends ClassMapperBase<StickerCategoryModel> {
  StickerCategoryModelMapper._();

  static StickerCategoryModelMapper? _instance;
  static StickerCategoryModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = StickerCategoryModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'StickerCategoryModel';

  static int _$stickerCategoryId(StickerCategoryModel v) => v.stickerCategoryId;
  static const Field<StickerCategoryModel, int> _f$stickerCategoryId = Field(
      'stickerCategoryId', _$stickerCategoryId,
      key: 'sticker_category_id');
  static String _$name(StickerCategoryModel v) => v.name;
  static const Field<StickerCategoryModel, String> _f$name =
      Field('name', _$name);
  static String _$description(StickerCategoryModel v) => v.description;
  static const Field<StickerCategoryModel, String> _f$description =
      Field('description', _$description);

  @override
  final MappableFields<StickerCategoryModel> fields = const {
    #stickerCategoryId: _f$stickerCategoryId,
    #name: _f$name,
    #description: _f$description,
  };

  static StickerCategoryModel _instantiate(DecodingData data) {
    return StickerCategoryModel(
        stickerCategoryId: data.dec(_f$stickerCategoryId),
        name: data.dec(_f$name),
        description: data.dec(_f$description));
  }

  @override
  final Function instantiate = _instantiate;

  static StickerCategoryModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<StickerCategoryModel>(map);
  }

  static StickerCategoryModel fromJson(String json) {
    return ensureInitialized().decodeJson<StickerCategoryModel>(json);
  }
}

mixin StickerCategoryModelMappable {
  String toJson() {
    return StickerCategoryModelMapper.ensureInitialized()
        .encodeJson<StickerCategoryModel>(this as StickerCategoryModel);
  }

  Map<String, dynamic> toMap() {
    return StickerCategoryModelMapper.ensureInitialized()
        .encodeMap<StickerCategoryModel>(this as StickerCategoryModel);
  }

  StickerCategoryModelCopyWith<StickerCategoryModel, StickerCategoryModel,
          StickerCategoryModel>
      get copyWith => _StickerCategoryModelCopyWithImpl(
          this as StickerCategoryModel, $identity, $identity);
  @override
  String toString() {
    return StickerCategoryModelMapper.ensureInitialized()
        .stringifyValue(this as StickerCategoryModel);
  }

  @override
  bool operator ==(Object other) {
    return StickerCategoryModelMapper.ensureInitialized()
        .equalsValue(this as StickerCategoryModel, other);
  }

  @override
  int get hashCode {
    return StickerCategoryModelMapper.ensureInitialized()
        .hashValue(this as StickerCategoryModel);
  }
}

extension StickerCategoryModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, StickerCategoryModel, $Out> {
  StickerCategoryModelCopyWith<$R, StickerCategoryModel, $Out>
      get $asStickerCategoryModel =>
          $base.as((v, t, t2) => _StickerCategoryModelCopyWithImpl(v, t, t2));
}

abstract class StickerCategoryModelCopyWith<
    $R,
    $In extends StickerCategoryModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? stickerCategoryId, String? name, String? description});
  StickerCategoryModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _StickerCategoryModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, StickerCategoryModel, $Out>
    implements StickerCategoryModelCopyWith<$R, StickerCategoryModel, $Out> {
  _StickerCategoryModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<StickerCategoryModel> $mapper =
      StickerCategoryModelMapper.ensureInitialized();
  @override
  $R call({int? stickerCategoryId, String? name, String? description}) =>
      $apply(FieldCopyWithData({
        if (stickerCategoryId != null) #stickerCategoryId: stickerCategoryId,
        if (name != null) #name: name,
        if (description != null) #description: description
      }));
  @override
  StickerCategoryModel $make(CopyWithData data) => StickerCategoryModel(
      stickerCategoryId:
          data.get(#stickerCategoryId, or: $value.stickerCategoryId),
      name: data.get(#name, or: $value.name),
      description: data.get(#description, or: $value.description));

  @override
  StickerCategoryModelCopyWith<$R2, StickerCategoryModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _StickerCategoryModelCopyWithImpl($value, $cast, t);
}

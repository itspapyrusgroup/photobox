// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'sticker_model.dart';

class StickerModelMapper extends ClassMapperBase<StickerModel> {
  StickerModelMapper._();

  static StickerModelMapper? _instance;
  static StickerModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = StickerModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'StickerModel';

  static int _$categoryId(StickerModel v) => v.categoryId;
  static const Field<StickerModel, int> _f$categoryId =
      Field('categoryId', _$categoryId, key: 'category_id');
  static String _$imageUrl(StickerModel v) => v.imageUrl;
  static const Field<StickerModel, String> _f$imageUrl =
      Field('imageUrl', _$imageUrl, key: 'image_url');
  static String _$name(StickerModel v) => v.name;
  static const Field<StickerModel, String> _f$name = Field('name', _$name);
  static int _$stickerId(StickerModel v) => v.stickerId;
  static const Field<StickerModel, int> _f$stickerId =
      Field('stickerId', _$stickerId, key: 'sticker_id');

  @override
  final MappableFields<StickerModel> fields = const {
    #categoryId: _f$categoryId,
    #imageUrl: _f$imageUrl,
    #name: _f$name,
    #stickerId: _f$stickerId,
  };

  static StickerModel _instantiate(DecodingData data) {
    return StickerModel(
        categoryId: data.dec(_f$categoryId),
        imageUrl: data.dec(_f$imageUrl),
        name: data.dec(_f$name),
        stickerId: data.dec(_f$stickerId));
  }

  @override
  final Function instantiate = _instantiate;

  static StickerModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<StickerModel>(map);
  }

  static StickerModel fromJson(String json) {
    return ensureInitialized().decodeJson<StickerModel>(json);
  }
}

mixin StickerModelMappable {
  String toJson() {
    return StickerModelMapper.ensureInitialized()
        .encodeJson<StickerModel>(this as StickerModel);
  }

  Map<String, dynamic> toMap() {
    return StickerModelMapper.ensureInitialized()
        .encodeMap<StickerModel>(this as StickerModel);
  }

  StickerModelCopyWith<StickerModel, StickerModel, StickerModel> get copyWith =>
      _StickerModelCopyWithImpl(this as StickerModel, $identity, $identity);
  @override
  String toString() {
    return StickerModelMapper.ensureInitialized()
        .stringifyValue(this as StickerModel);
  }

  @override
  bool operator ==(Object other) {
    return StickerModelMapper.ensureInitialized()
        .equalsValue(this as StickerModel, other);
  }

  @override
  int get hashCode {
    return StickerModelMapper.ensureInitialized()
        .hashValue(this as StickerModel);
  }
}

extension StickerModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, StickerModel, $Out> {
  StickerModelCopyWith<$R, StickerModel, $Out> get $asStickerModel =>
      $base.as((v, t, t2) => _StickerModelCopyWithImpl(v, t, t2));
}

abstract class StickerModelCopyWith<$R, $In extends StickerModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? categoryId, String? imageUrl, String? name, int? stickerId});
  StickerModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _StickerModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, StickerModel, $Out>
    implements StickerModelCopyWith<$R, StickerModel, $Out> {
  _StickerModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<StickerModel> $mapper =
      StickerModelMapper.ensureInitialized();
  @override
  $R call({int? categoryId, String? imageUrl, String? name, int? stickerId}) =>
      $apply(FieldCopyWithData({
        if (categoryId != null) #categoryId: categoryId,
        if (imageUrl != null) #imageUrl: imageUrl,
        if (name != null) #name: name,
        if (stickerId != null) #stickerId: stickerId
      }));
  @override
  StickerModel $make(CopyWithData data) => StickerModel(
      categoryId: data.get(#categoryId, or: $value.categoryId),
      imageUrl: data.get(#imageUrl, or: $value.imageUrl),
      name: data.get(#name, or: $value.name),
      stickerId: data.get(#stickerId, or: $value.stickerId));

  @override
  StickerModelCopyWith<$R2, StickerModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _StickerModelCopyWithImpl($value, $cast, t);
}

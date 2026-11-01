// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'background_category_model.dart';

class BackgroundCategoryModelMapper
    extends ClassMapperBase<BackgroundCategoryModel> {
  BackgroundCategoryModelMapper._();

  static BackgroundCategoryModelMapper? _instance;
  static BackgroundCategoryModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = BackgroundCategoryModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'BackgroundCategoryModel';

  static int _$backgroundCategoryId(BackgroundCategoryModel v) =>
      v.backgroundCategoryId;
  static const Field<BackgroundCategoryModel, int> _f$backgroundCategoryId =
      Field('backgroundCategoryId', _$backgroundCategoryId,
          key: 'background_category_id');
  static String _$name(BackgroundCategoryModel v) => v.name;
  static const Field<BackgroundCategoryModel, String> _f$name =
      Field('name', _$name);

  @override
  final MappableFields<BackgroundCategoryModel> fields = const {
    #backgroundCategoryId: _f$backgroundCategoryId,
    #name: _f$name,
  };

  static BackgroundCategoryModel _instantiate(DecodingData data) {
    return BackgroundCategoryModel(
        backgroundCategoryId: data.dec(_f$backgroundCategoryId),
        name: data.dec(_f$name));
  }

  @override
  final Function instantiate = _instantiate;

  static BackgroundCategoryModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<BackgroundCategoryModel>(map);
  }

  static BackgroundCategoryModel fromJson(String json) {
    return ensureInitialized().decodeJson<BackgroundCategoryModel>(json);
  }
}

mixin BackgroundCategoryModelMappable {
  String toJson() {
    return BackgroundCategoryModelMapper.ensureInitialized()
        .encodeJson<BackgroundCategoryModel>(this as BackgroundCategoryModel);
  }

  Map<String, dynamic> toMap() {
    return BackgroundCategoryModelMapper.ensureInitialized()
        .encodeMap<BackgroundCategoryModel>(this as BackgroundCategoryModel);
  }

  BackgroundCategoryModelCopyWith<BackgroundCategoryModel,
          BackgroundCategoryModel, BackgroundCategoryModel>
      get copyWith => _BackgroundCategoryModelCopyWithImpl(
          this as BackgroundCategoryModel, $identity, $identity);
  @override
  String toString() {
    return BackgroundCategoryModelMapper.ensureInitialized()
        .stringifyValue(this as BackgroundCategoryModel);
  }

  @override
  bool operator ==(Object other) {
    return BackgroundCategoryModelMapper.ensureInitialized()
        .equalsValue(this as BackgroundCategoryModel, other);
  }

  @override
  int get hashCode {
    return BackgroundCategoryModelMapper.ensureInitialized()
        .hashValue(this as BackgroundCategoryModel);
  }
}

extension BackgroundCategoryModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, BackgroundCategoryModel, $Out> {
  BackgroundCategoryModelCopyWith<$R, BackgroundCategoryModel, $Out>
      get $asBackgroundCategoryModel => $base
          .as((v, t, t2) => _BackgroundCategoryModelCopyWithImpl(v, t, t2));
}

abstract class BackgroundCategoryModelCopyWith<
    $R,
    $In extends BackgroundCategoryModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? backgroundCategoryId, String? name});
  BackgroundCategoryModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _BackgroundCategoryModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, BackgroundCategoryModel, $Out>
    implements
        BackgroundCategoryModelCopyWith<$R, BackgroundCategoryModel, $Out> {
  _BackgroundCategoryModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<BackgroundCategoryModel> $mapper =
      BackgroundCategoryModelMapper.ensureInitialized();
  @override
  $R call({int? backgroundCategoryId, String? name}) =>
      $apply(FieldCopyWithData({
        if (backgroundCategoryId != null)
          #backgroundCategoryId: backgroundCategoryId,
        if (name != null) #name: name
      }));
  @override
  BackgroundCategoryModel $make(CopyWithData data) => BackgroundCategoryModel(
      backgroundCategoryId:
          data.get(#backgroundCategoryId, or: $value.backgroundCategoryId),
      name: data.get(#name, or: $value.name));

  @override
  BackgroundCategoryModelCopyWith<$R2, BackgroundCategoryModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _BackgroundCategoryModelCopyWithImpl($value, $cast, t);
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'photo_path_model.dart';

class PhotoPathModelMapper extends ClassMapperBase<PhotoPathModel> {
  PhotoPathModelMapper._();

  static PhotoPathModelMapper? _instance;
  static PhotoPathModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PhotoPathModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'PhotoPathModel';

  static String _$filePath(PhotoPathModel v) => v.filePath;
  static const Field<PhotoPathModel, String> _f$filePath =
      Field('filePath', _$filePath);

  @override
  final MappableFields<PhotoPathModel> fields = const {
    #filePath: _f$filePath,
  };

  static PhotoPathModel _instantiate(DecodingData data) {
    return PhotoPathModel(filePath: data.dec(_f$filePath));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotoPathModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PhotoPathModel>(map);
  }

  static PhotoPathModel fromJson(String json) {
    return ensureInitialized().decodeJson<PhotoPathModel>(json);
  }
}

mixin PhotoPathModelMappable {
  String toJson() {
    return PhotoPathModelMapper.ensureInitialized()
        .encodeJson<PhotoPathModel>(this as PhotoPathModel);
  }

  Map<String, dynamic> toMap() {
    return PhotoPathModelMapper.ensureInitialized()
        .encodeMap<PhotoPathModel>(this as PhotoPathModel);
  }

  PhotoPathModelCopyWith<PhotoPathModel, PhotoPathModel, PhotoPathModel>
      get copyWith => _PhotoPathModelCopyWithImpl(
          this as PhotoPathModel, $identity, $identity);
  @override
  String toString() {
    return PhotoPathModelMapper.ensureInitialized()
        .stringifyValue(this as PhotoPathModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotoPathModelMapper.ensureInitialized()
        .equalsValue(this as PhotoPathModel, other);
  }

  @override
  int get hashCode {
    return PhotoPathModelMapper.ensureInitialized()
        .hashValue(this as PhotoPathModel);
  }
}

extension PhotoPathModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotoPathModel, $Out> {
  PhotoPathModelCopyWith<$R, PhotoPathModel, $Out> get $asPhotoPathModel =>
      $base.as((v, t, t2) => _PhotoPathModelCopyWithImpl(v, t, t2));
}

abstract class PhotoPathModelCopyWith<$R, $In extends PhotoPathModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? filePath});
  PhotoPathModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PhotoPathModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotoPathModel, $Out>
    implements PhotoPathModelCopyWith<$R, PhotoPathModel, $Out> {
  _PhotoPathModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotoPathModel> $mapper =
      PhotoPathModelMapper.ensureInitialized();
  @override
  $R call({String? filePath}) =>
      $apply(FieldCopyWithData({if (filePath != null) #filePath: filePath}));
  @override
  PhotoPathModel $make(CopyWithData data) =>
      PhotoPathModel(filePath: data.get(#filePath, or: $value.filePath));

  @override
  PhotoPathModelCopyWith<$R2, PhotoPathModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PhotoPathModelCopyWithImpl($value, $cast, t);
}

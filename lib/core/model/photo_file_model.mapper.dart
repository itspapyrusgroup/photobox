// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'photo_file_model.dart';

class PhotoFileModelMapper extends ClassMapperBase<PhotoFileModel> {
  PhotoFileModelMapper._();

  static PhotoFileModelMapper? _instance;
  static PhotoFileModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PhotoFileModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'PhotoFileModel';

  static String _$filePath(PhotoFileModel v) => v.filePath;
  static const Field<PhotoFileModel, String> _f$filePath =
      Field('filePath', _$filePath, key: 'file_path');
  static Uint8List _$fileBytes(PhotoFileModel v) => v.fileBytes;
  static const Field<PhotoFileModel, Uint8List> _f$fileBytes =
      Field('fileBytes', _$fileBytes, key: 'file_bytes');

  @override
  final MappableFields<PhotoFileModel> fields = const {
    #filePath: _f$filePath,
    #fileBytes: _f$fileBytes,
  };

  static PhotoFileModel _instantiate(DecodingData data) {
    return PhotoFileModel(
        filePath: data.dec(_f$filePath), fileBytes: data.dec(_f$fileBytes));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotoFileModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PhotoFileModel>(map);
  }

  static PhotoFileModel fromJson(String json) {
    return ensureInitialized().decodeJson<PhotoFileModel>(json);
  }
}

mixin PhotoFileModelMappable {
  String toJson() {
    return PhotoFileModelMapper.ensureInitialized()
        .encodeJson<PhotoFileModel>(this as PhotoFileModel);
  }

  Map<String, dynamic> toMap() {
    return PhotoFileModelMapper.ensureInitialized()
        .encodeMap<PhotoFileModel>(this as PhotoFileModel);
  }

  PhotoFileModelCopyWith<PhotoFileModel, PhotoFileModel, PhotoFileModel>
      get copyWith => _PhotoFileModelCopyWithImpl(
          this as PhotoFileModel, $identity, $identity);
  @override
  String toString() {
    return PhotoFileModelMapper.ensureInitialized()
        .stringifyValue(this as PhotoFileModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotoFileModelMapper.ensureInitialized()
        .equalsValue(this as PhotoFileModel, other);
  }

  @override
  int get hashCode {
    return PhotoFileModelMapper.ensureInitialized()
        .hashValue(this as PhotoFileModel);
  }
}

extension PhotoFileModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotoFileModel, $Out> {
  PhotoFileModelCopyWith<$R, PhotoFileModel, $Out> get $asPhotoFileModel =>
      $base.as((v, t, t2) => _PhotoFileModelCopyWithImpl(v, t, t2));
}

abstract class PhotoFileModelCopyWith<$R, $In extends PhotoFileModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? filePath, Uint8List? fileBytes});
  PhotoFileModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PhotoFileModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotoFileModel, $Out>
    implements PhotoFileModelCopyWith<$R, PhotoFileModel, $Out> {
  _PhotoFileModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotoFileModel> $mapper =
      PhotoFileModelMapper.ensureInitialized();
  @override
  $R call({String? filePath, Uint8List? fileBytes}) =>
      $apply(FieldCopyWithData({
        if (filePath != null) #filePath: filePath,
        if (fileBytes != null) #fileBytes: fileBytes
      }));
  @override
  PhotoFileModel $make(CopyWithData data) => PhotoFileModel(
      filePath: data.get(#filePath, or: $value.filePath),
      fileBytes: data.get(#fileBytes, or: $value.fileBytes));

  @override
  PhotoFileModelCopyWith<$R2, PhotoFileModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PhotoFileModelCopyWithImpl($value, $cast, t);
}

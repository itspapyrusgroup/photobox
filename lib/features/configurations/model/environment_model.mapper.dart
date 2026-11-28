// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'environment_model.dart';

class EnvironmentModelMapper extends ClassMapperBase<EnvironmentModel> {
  EnvironmentModelMapper._();

  static EnvironmentModelMapper? _instance;
  static EnvironmentModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = EnvironmentModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'EnvironmentModel';

  static String _$deviceIp(EnvironmentModel v) => v.deviceIp;
  static const Field<EnvironmentModel, String> _f$deviceIp =
      Field('deviceIp', _$deviceIp, key: 'device_ip', opt: true, def: '');
  static String _$bffApiUrl(EnvironmentModel v) => v.bffApiUrl;
  static const Field<EnvironmentModel, String> _f$bffApiUrl =
      Field('bffApiUrl', _$bffApiUrl, key: 'bff_api_url', opt: true, def: '');
  static String _$bffApiKey(EnvironmentModel v) => v.bffApiKey;
  static const Field<EnvironmentModel, String> _f$bffApiKey =
      Field('bffApiKey', _$bffApiKey, key: 'bff_api_key', opt: true, def: '');
  static String _$cameraApiUrl(EnvironmentModel v) => v.cameraApiUrl;
  static const Field<EnvironmentModel, String> _f$cameraApiUrl = Field(
      'cameraApiUrl', _$cameraApiUrl,
      key: 'camera_api_url', opt: true, def: '');
  static String _$cameraApiKey(EnvironmentModel v) => v.cameraApiKey;
  static const Field<EnvironmentModel, String> _f$cameraApiKey = Field(
      'cameraApiKey', _$cameraApiKey,
      key: 'camera_api_key', opt: true, def: '');
  static String _$photosPath(EnvironmentModel v) => v.photosPath;
  static const Field<EnvironmentModel, String> _f$photosPath =
      Field('photosPath', _$photosPath, key: 'photos_path', opt: true, def: '');
  static bool _$cloudPhotos(EnvironmentModel v) => v.cloudPhotos;
  static const Field<EnvironmentModel, bool> _f$cloudPhotos = Field(
      'cloudPhotos', _$cloudPhotos,
      key: 'cloud_photos', opt: true, def: false);

  @override
  final MappableFields<EnvironmentModel> fields = const {
    #deviceIp: _f$deviceIp,
    #bffApiUrl: _f$bffApiUrl,
    #bffApiKey: _f$bffApiKey,
    #cameraApiUrl: _f$cameraApiUrl,
    #cameraApiKey: _f$cameraApiKey,
    #photosPath: _f$photosPath,
    #cloudPhotos: _f$cloudPhotos,
  };

  static EnvironmentModel _instantiate(DecodingData data) {
    return EnvironmentModel(
        deviceIp: data.dec(_f$deviceIp),
        bffApiUrl: data.dec(_f$bffApiUrl),
        bffApiKey: data.dec(_f$bffApiKey),
        cameraApiUrl: data.dec(_f$cameraApiUrl),
        cameraApiKey: data.dec(_f$cameraApiKey),
        photosPath: data.dec(_f$photosPath),
        cloudPhotos: data.dec(_f$cloudPhotos));
  }

  @override
  final Function instantiate = _instantiate;

  static EnvironmentModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<EnvironmentModel>(map);
  }

  static EnvironmentModel fromJson(String json) {
    return ensureInitialized().decodeJson<EnvironmentModel>(json);
  }
}

mixin EnvironmentModelMappable {
  String toJson() {
    return EnvironmentModelMapper.ensureInitialized()
        .encodeJson<EnvironmentModel>(this as EnvironmentModel);
  }

  Map<String, dynamic> toMap() {
    return EnvironmentModelMapper.ensureInitialized()
        .encodeMap<EnvironmentModel>(this as EnvironmentModel);
  }

  EnvironmentModelCopyWith<EnvironmentModel, EnvironmentModel, EnvironmentModel>
      get copyWith => _EnvironmentModelCopyWithImpl(
          this as EnvironmentModel, $identity, $identity);
  @override
  String toString() {
    return EnvironmentModelMapper.ensureInitialized()
        .stringifyValue(this as EnvironmentModel);
  }

  @override
  bool operator ==(Object other) {
    return EnvironmentModelMapper.ensureInitialized()
        .equalsValue(this as EnvironmentModel, other);
  }

  @override
  int get hashCode {
    return EnvironmentModelMapper.ensureInitialized()
        .hashValue(this as EnvironmentModel);
  }
}

extension EnvironmentModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, EnvironmentModel, $Out> {
  EnvironmentModelCopyWith<$R, EnvironmentModel, $Out>
      get $asEnvironmentModel =>
          $base.as((v, t, t2) => _EnvironmentModelCopyWithImpl(v, t, t2));
}

abstract class EnvironmentModelCopyWith<$R, $In extends EnvironmentModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? deviceIp,
      String? bffApiUrl,
      String? bffApiKey,
      String? cameraApiUrl,
      String? cameraApiKey,
      String? photosPath,
      bool? cloudPhotos});
  EnvironmentModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _EnvironmentModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, EnvironmentModel, $Out>
    implements EnvironmentModelCopyWith<$R, EnvironmentModel, $Out> {
  _EnvironmentModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<EnvironmentModel> $mapper =
      EnvironmentModelMapper.ensureInitialized();
  @override
  $R call(
          {String? deviceIp,
          String? bffApiUrl,
          String? bffApiKey,
          String? cameraApiUrl,
          String? cameraApiKey,
          String? photosPath,
          bool? cloudPhotos}) =>
      $apply(FieldCopyWithData({
        if (deviceIp != null) #deviceIp: deviceIp,
        if (bffApiUrl != null) #bffApiUrl: bffApiUrl,
        if (bffApiKey != null) #bffApiKey: bffApiKey,
        if (cameraApiUrl != null) #cameraApiUrl: cameraApiUrl,
        if (cameraApiKey != null) #cameraApiKey: cameraApiKey,
        if (photosPath != null) #photosPath: photosPath,
        if (cloudPhotos != null) #cloudPhotos: cloudPhotos
      }));
  @override
  EnvironmentModel $make(CopyWithData data) => EnvironmentModel(
      deviceIp: data.get(#deviceIp, or: $value.deviceIp),
      bffApiUrl: data.get(#bffApiUrl, or: $value.bffApiUrl),
      bffApiKey: data.get(#bffApiKey, or: $value.bffApiKey),
      cameraApiUrl: data.get(#cameraApiUrl, or: $value.cameraApiUrl),
      cameraApiKey: data.get(#cameraApiKey, or: $value.cameraApiKey),
      photosPath: data.get(#photosPath, or: $value.photosPath),
      cloudPhotos: data.get(#cloudPhotos, or: $value.cloudPhotos));

  @override
  EnvironmentModelCopyWith<$R2, EnvironmentModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _EnvironmentModelCopyWithImpl($value, $cast, t);
}

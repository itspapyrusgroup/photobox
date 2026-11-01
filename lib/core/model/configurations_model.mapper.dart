// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'configurations_model.dart';

class ConfigurationsModelMapper extends ClassMapperBase<ConfigurationsModel> {
  ConfigurationsModelMapper._();

  static ConfigurationsModelMapper? _instance;
  static ConfigurationsModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ConfigurationsModelMapper._());
      EnvironmentModelMapper.ensureInitialized();
      CameraModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'ConfigurationsModel';

  static EnvironmentModel _$environment(ConfigurationsModel v) => v.environment;
  static const Field<ConfigurationsModel, EnvironmentModel> _f$environment =
      Field('environment', _$environment,
          opt: true, def: const EnvironmentModel());
  static int _$cameraRotationDegrees(ConfigurationsModel v) =>
      v.cameraRotationDegrees;
  static const Field<ConfigurationsModel, int> _f$cameraRotationDegrees = Field(
      'cameraRotationDegrees', _$cameraRotationDegrees,
      key: 'camera_rotation_degrees', opt: true, def: 0);
  static CameraModel? _$usedCamera(ConfigurationsModel v) => v.usedCamera;
  static const Field<ConfigurationsModel, CameraModel> _f$usedCamera =
      Field('usedCamera', _$usedCamera, key: 'used_camera', opt: true);
  static String? _$usedPrinter(ConfigurationsModel v) => v.usedPrinter;
  static const Field<ConfigurationsModel, String> _f$usedPrinter =
      Field('usedPrinter', _$usedPrinter, key: 'used_printer', opt: true);

  @override
  final MappableFields<ConfigurationsModel> fields = const {
    #environment: _f$environment,
    #cameraRotationDegrees: _f$cameraRotationDegrees,
    #usedCamera: _f$usedCamera,
    #usedPrinter: _f$usedPrinter,
  };

  static ConfigurationsModel _instantiate(DecodingData data) {
    return ConfigurationsModel(
        environment: data.dec(_f$environment),
        cameraRotationDegrees: data.dec(_f$cameraRotationDegrees),
        usedCamera: data.dec(_f$usedCamera),
        usedPrinter: data.dec(_f$usedPrinter));
  }

  @override
  final Function instantiate = _instantiate;

  static ConfigurationsModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ConfigurationsModel>(map);
  }

  static ConfigurationsModel fromJson(String json) {
    return ensureInitialized().decodeJson<ConfigurationsModel>(json);
  }
}

mixin ConfigurationsModelMappable {
  String toJson() {
    return ConfigurationsModelMapper.ensureInitialized()
        .encodeJson<ConfigurationsModel>(this as ConfigurationsModel);
  }

  Map<String, dynamic> toMap() {
    return ConfigurationsModelMapper.ensureInitialized()
        .encodeMap<ConfigurationsModel>(this as ConfigurationsModel);
  }

  ConfigurationsModelCopyWith<ConfigurationsModel, ConfigurationsModel,
          ConfigurationsModel>
      get copyWith => _ConfigurationsModelCopyWithImpl(
          this as ConfigurationsModel, $identity, $identity);
  @override
  String toString() {
    return ConfigurationsModelMapper.ensureInitialized()
        .stringifyValue(this as ConfigurationsModel);
  }

  @override
  bool operator ==(Object other) {
    return ConfigurationsModelMapper.ensureInitialized()
        .equalsValue(this as ConfigurationsModel, other);
  }

  @override
  int get hashCode {
    return ConfigurationsModelMapper.ensureInitialized()
        .hashValue(this as ConfigurationsModel);
  }
}

extension ConfigurationsModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ConfigurationsModel, $Out> {
  ConfigurationsModelCopyWith<$R, ConfigurationsModel, $Out>
      get $asConfigurationsModel =>
          $base.as((v, t, t2) => _ConfigurationsModelCopyWithImpl(v, t, t2));
}

abstract class ConfigurationsModelCopyWith<$R, $In extends ConfigurationsModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  EnvironmentModelCopyWith<$R, EnvironmentModel, EnvironmentModel>
      get environment;
  CameraModelCopyWith<$R, CameraModel, CameraModel>? get usedCamera;
  $R call(
      {EnvironmentModel? environment,
      int? cameraRotationDegrees,
      CameraModel? usedCamera,
      String? usedPrinter});
  ConfigurationsModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _ConfigurationsModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ConfigurationsModel, $Out>
    implements ConfigurationsModelCopyWith<$R, ConfigurationsModel, $Out> {
  _ConfigurationsModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ConfigurationsModel> $mapper =
      ConfigurationsModelMapper.ensureInitialized();
  @override
  EnvironmentModelCopyWith<$R, EnvironmentModel, EnvironmentModel>
      get environment =>
          $value.environment.copyWith.$chain((v) => call(environment: v));
  @override
  CameraModelCopyWith<$R, CameraModel, CameraModel>? get usedCamera =>
      $value.usedCamera?.copyWith.$chain((v) => call(usedCamera: v));
  @override
  $R call(
          {EnvironmentModel? environment,
          int? cameraRotationDegrees,
          Object? usedCamera = $none,
          Object? usedPrinter = $none}) =>
      $apply(FieldCopyWithData({
        if (environment != null) #environment: environment,
        if (cameraRotationDegrees != null)
          #cameraRotationDegrees: cameraRotationDegrees,
        if (usedCamera != $none) #usedCamera: usedCamera,
        if (usedPrinter != $none) #usedPrinter: usedPrinter
      }));
  @override
  ConfigurationsModel $make(CopyWithData data) => ConfigurationsModel(
      environment: data.get(#environment, or: $value.environment),
      cameraRotationDegrees:
          data.get(#cameraRotationDegrees, or: $value.cameraRotationDegrees),
      usedCamera: data.get(#usedCamera, or: $value.usedCamera),
      usedPrinter: data.get(#usedPrinter, or: $value.usedPrinter));

  @override
  ConfigurationsModelCopyWith<$R2, ConfigurationsModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _ConfigurationsModelCopyWithImpl($value, $cast, t);
}

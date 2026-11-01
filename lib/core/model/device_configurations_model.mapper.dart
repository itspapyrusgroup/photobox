// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'device_configurations_model.dart';

class DeviceConfigurationsModelMapper
    extends ClassMapperBase<DeviceConfigurationsModel> {
  DeviceConfigurationsModelMapper._();

  static DeviceConfigurationsModelMapper? _instance;
  static DeviceConfigurationsModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = DeviceConfigurationsModelMapper._());
      ServicePageModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'DeviceConfigurationsModel';

  static String? _$boothName(DeviceConfigurationsModel v) => v.boothName;
  static const Field<DeviceConfigurationsModel, String> _f$boothName =
      Field('boothName', _$boothName, opt: true);
  static ServicePageModel? _$serviceType(DeviceConfigurationsModel v) =>
      v.serviceType;
  static const Field<DeviceConfigurationsModel, ServicePageModel>
      _f$serviceType = Field('serviceType', _$serviceType, opt: true);

  @override
  final MappableFields<DeviceConfigurationsModel> fields = const {
    #boothName: _f$boothName,
    #serviceType: _f$serviceType,
  };

  static DeviceConfigurationsModel _instantiate(DecodingData data) {
    return DeviceConfigurationsModel(
        boothName: data.dec(_f$boothName),
        serviceType: data.dec(_f$serviceType));
  }

  @override
  final Function instantiate = _instantiate;

  static DeviceConfigurationsModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<DeviceConfigurationsModel>(map);
  }

  static DeviceConfigurationsModel fromJson(String json) {
    return ensureInitialized().decodeJson<DeviceConfigurationsModel>(json);
  }
}

mixin DeviceConfigurationsModelMappable {
  String toJson() {
    return DeviceConfigurationsModelMapper.ensureInitialized()
        .encodeJson<DeviceConfigurationsModel>(
            this as DeviceConfigurationsModel);
  }

  Map<String, dynamic> toMap() {
    return DeviceConfigurationsModelMapper.ensureInitialized()
        .encodeMap<DeviceConfigurationsModel>(
            this as DeviceConfigurationsModel);
  }

  DeviceConfigurationsModelCopyWith<DeviceConfigurationsModel,
          DeviceConfigurationsModel, DeviceConfigurationsModel>
      get copyWith => _DeviceConfigurationsModelCopyWithImpl(
          this as DeviceConfigurationsModel, $identity, $identity);
  @override
  String toString() {
    return DeviceConfigurationsModelMapper.ensureInitialized()
        .stringifyValue(this as DeviceConfigurationsModel);
  }

  @override
  bool operator ==(Object other) {
    return DeviceConfigurationsModelMapper.ensureInitialized()
        .equalsValue(this as DeviceConfigurationsModel, other);
  }

  @override
  int get hashCode {
    return DeviceConfigurationsModelMapper.ensureInitialized()
        .hashValue(this as DeviceConfigurationsModel);
  }
}

extension DeviceConfigurationsModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, DeviceConfigurationsModel, $Out> {
  DeviceConfigurationsModelCopyWith<$R, DeviceConfigurationsModel, $Out>
      get $asDeviceConfigurationsModel => $base
          .as((v, t, t2) => _DeviceConfigurationsModelCopyWithImpl(v, t, t2));
}

abstract class DeviceConfigurationsModelCopyWith<
    $R,
    $In extends DeviceConfigurationsModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  ServicePageModelCopyWith<$R, ServicePageModel, ServicePageModel>?
      get serviceType;
  $R call({String? boothName, ServicePageModel? serviceType});
  DeviceConfigurationsModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _DeviceConfigurationsModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, DeviceConfigurationsModel, $Out>
    implements
        DeviceConfigurationsModelCopyWith<$R, DeviceConfigurationsModel, $Out> {
  _DeviceConfigurationsModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<DeviceConfigurationsModel> $mapper =
      DeviceConfigurationsModelMapper.ensureInitialized();
  @override
  ServicePageModelCopyWith<$R, ServicePageModel, ServicePageModel>?
      get serviceType =>
          $value.serviceType?.copyWith.$chain((v) => call(serviceType: v));
  @override
  $R call({Object? boothName = $none, Object? serviceType = $none}) =>
      $apply(FieldCopyWithData({
        if (boothName != $none) #boothName: boothName,
        if (serviceType != $none) #serviceType: serviceType
      }));
  @override
  DeviceConfigurationsModel $make(CopyWithData data) =>
      DeviceConfigurationsModel(
          boothName: data.get(#boothName, or: $value.boothName),
          serviceType: data.get(#serviceType, or: $value.serviceType));

  @override
  DeviceConfigurationsModelCopyWith<$R2, DeviceConfigurationsModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _DeviceConfigurationsModelCopyWithImpl($value, $cast, t);
}

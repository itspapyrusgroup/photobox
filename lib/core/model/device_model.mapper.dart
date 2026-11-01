// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'device_model.dart';

class DeviceModelMapper extends ClassMapperBase<DeviceModel> {
  DeviceModelMapper._();

  static DeviceModelMapper? _instance;
  static DeviceModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = DeviceModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'DeviceModel';

  static int _$deviceId(DeviceModel v) => v.deviceId;
  static const Field<DeviceModel, int> _f$deviceId =
      Field('deviceId', _$deviceId, key: 'device_id');
  static String _$deviceName(DeviceModel v) => v.deviceName;
  static const Field<DeviceModel, String> _f$deviceName =
      Field('deviceName', _$deviceName, key: 'device_name');
  static String _$uniqueCode(DeviceModel v) => v.uniqueCode;
  static const Field<DeviceModel, String> _f$uniqueCode =
      Field('uniqueCode', _$uniqueCode, key: 'unique_code');
  static int _$branchId(DeviceModel v) => v.branchId;
  static const Field<DeviceModel, int> _f$branchId =
      Field('branchId', _$branchId, key: 'branch_id');

  @override
  final MappableFields<DeviceModel> fields = const {
    #deviceId: _f$deviceId,
    #deviceName: _f$deviceName,
    #uniqueCode: _f$uniqueCode,
    #branchId: _f$branchId,
  };

  static DeviceModel _instantiate(DecodingData data) {
    return DeviceModel(
        deviceId: data.dec(_f$deviceId),
        deviceName: data.dec(_f$deviceName),
        uniqueCode: data.dec(_f$uniqueCode),
        branchId: data.dec(_f$branchId));
  }

  @override
  final Function instantiate = _instantiate;

  static DeviceModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<DeviceModel>(map);
  }

  static DeviceModel fromJson(String json) {
    return ensureInitialized().decodeJson<DeviceModel>(json);
  }
}

mixin DeviceModelMappable {
  String toJson() {
    return DeviceModelMapper.ensureInitialized()
        .encodeJson<DeviceModel>(this as DeviceModel);
  }

  Map<String, dynamic> toMap() {
    return DeviceModelMapper.ensureInitialized()
        .encodeMap<DeviceModel>(this as DeviceModel);
  }

  DeviceModelCopyWith<DeviceModel, DeviceModel, DeviceModel> get copyWith =>
      _DeviceModelCopyWithImpl(this as DeviceModel, $identity, $identity);
  @override
  String toString() {
    return DeviceModelMapper.ensureInitialized()
        .stringifyValue(this as DeviceModel);
  }

  @override
  bool operator ==(Object other) {
    return DeviceModelMapper.ensureInitialized()
        .equalsValue(this as DeviceModel, other);
  }

  @override
  int get hashCode {
    return DeviceModelMapper.ensureInitialized().hashValue(this as DeviceModel);
  }
}

extension DeviceModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, DeviceModel, $Out> {
  DeviceModelCopyWith<$R, DeviceModel, $Out> get $asDeviceModel =>
      $base.as((v, t, t2) => _DeviceModelCopyWithImpl(v, t, t2));
}

abstract class DeviceModelCopyWith<$R, $In extends DeviceModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {int? deviceId, String? deviceName, String? uniqueCode, int? branchId});
  DeviceModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _DeviceModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, DeviceModel, $Out>
    implements DeviceModelCopyWith<$R, DeviceModel, $Out> {
  _DeviceModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<DeviceModel> $mapper =
      DeviceModelMapper.ensureInitialized();
  @override
  $R call(
          {int? deviceId,
          String? deviceName,
          String? uniqueCode,
          int? branchId}) =>
      $apply(FieldCopyWithData({
        if (deviceId != null) #deviceId: deviceId,
        if (deviceName != null) #deviceName: deviceName,
        if (uniqueCode != null) #uniqueCode: uniqueCode,
        if (branchId != null) #branchId: branchId
      }));
  @override
  DeviceModel $make(CopyWithData data) => DeviceModel(
      deviceId: data.get(#deviceId, or: $value.deviceId),
      deviceName: data.get(#deviceName, or: $value.deviceName),
      uniqueCode: data.get(#uniqueCode, or: $value.uniqueCode),
      branchId: data.get(#branchId, or: $value.branchId));

  @override
  DeviceModelCopyWith<$R2, DeviceModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _DeviceModelCopyWithImpl($value, $cast, t);
}

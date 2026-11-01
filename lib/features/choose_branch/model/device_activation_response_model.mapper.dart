// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'device_activation_response_model.dart';

class DeviceActivationResponseModelMapper
    extends ClassMapperBase<DeviceActivationResponseModel> {
  DeviceActivationResponseModelMapper._();

  static DeviceActivationResponseModelMapper? _instance;
  static DeviceActivationResponseModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = DeviceActivationResponseModelMapper._());
      BranchModelMapper.ensureInitialized();
      DeviceModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'DeviceActivationResponseModel';

  static BranchModel _$branch(DeviceActivationResponseModel v) => v.branch;
  static const Field<DeviceActivationResponseModel, BranchModel> _f$branch =
      Field('branch', _$branch);
  static DeviceModel _$device(DeviceActivationResponseModel v) => v.device;
  static const Field<DeviceActivationResponseModel, DeviceModel> _f$device =
      Field('device', _$device);
  static String _$result(DeviceActivationResponseModel v) => v.result;
  static const Field<DeviceActivationResponseModel, String> _f$result =
      Field('result', _$result);

  @override
  final MappableFields<DeviceActivationResponseModel> fields = const {
    #branch: _f$branch,
    #device: _f$device,
    #result: _f$result,
  };

  static DeviceActivationResponseModel _instantiate(DecodingData data) {
    return DeviceActivationResponseModel(
        branch: data.dec(_f$branch),
        device: data.dec(_f$device),
        result: data.dec(_f$result));
  }

  @override
  final Function instantiate = _instantiate;

  static DeviceActivationResponseModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<DeviceActivationResponseModel>(map);
  }

  static DeviceActivationResponseModel fromJson(String json) {
    return ensureInitialized().decodeJson<DeviceActivationResponseModel>(json);
  }
}

mixin DeviceActivationResponseModelMappable {
  String toJson() {
    return DeviceActivationResponseModelMapper.ensureInitialized()
        .encodeJson<DeviceActivationResponseModel>(
            this as DeviceActivationResponseModel);
  }

  Map<String, dynamic> toMap() {
    return DeviceActivationResponseModelMapper.ensureInitialized()
        .encodeMap<DeviceActivationResponseModel>(
            this as DeviceActivationResponseModel);
  }

  DeviceActivationResponseModelCopyWith<DeviceActivationResponseModel,
          DeviceActivationResponseModel, DeviceActivationResponseModel>
      get copyWith => _DeviceActivationResponseModelCopyWithImpl(
          this as DeviceActivationResponseModel, $identity, $identity);
  @override
  String toString() {
    return DeviceActivationResponseModelMapper.ensureInitialized()
        .stringifyValue(this as DeviceActivationResponseModel);
  }

  @override
  bool operator ==(Object other) {
    return DeviceActivationResponseModelMapper.ensureInitialized()
        .equalsValue(this as DeviceActivationResponseModel, other);
  }

  @override
  int get hashCode {
    return DeviceActivationResponseModelMapper.ensureInitialized()
        .hashValue(this as DeviceActivationResponseModel);
  }
}

extension DeviceActivationResponseModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, DeviceActivationResponseModel, $Out> {
  DeviceActivationResponseModelCopyWith<$R, DeviceActivationResponseModel, $Out>
      get $asDeviceActivationResponseModel => $base.as(
          (v, t, t2) => _DeviceActivationResponseModelCopyWithImpl(v, t, t2));
}

abstract class DeviceActivationResponseModelCopyWith<
    $R,
    $In extends DeviceActivationResponseModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  BranchModelCopyWith<$R, BranchModel, BranchModel> get branch;
  DeviceModelCopyWith<$R, DeviceModel, DeviceModel> get device;
  $R call({BranchModel? branch, DeviceModel? device, String? result});
  DeviceActivationResponseModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _DeviceActivationResponseModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, DeviceActivationResponseModel, $Out>
    implements
        DeviceActivationResponseModelCopyWith<$R, DeviceActivationResponseModel,
            $Out> {
  _DeviceActivationResponseModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<DeviceActivationResponseModel> $mapper =
      DeviceActivationResponseModelMapper.ensureInitialized();
  @override
  BranchModelCopyWith<$R, BranchModel, BranchModel> get branch =>
      $value.branch.copyWith.$chain((v) => call(branch: v));
  @override
  DeviceModelCopyWith<$R, DeviceModel, DeviceModel> get device =>
      $value.device.copyWith.$chain((v) => call(device: v));
  @override
  $R call({BranchModel? branch, DeviceModel? device, String? result}) =>
      $apply(FieldCopyWithData({
        if (branch != null) #branch: branch,
        if (device != null) #device: device,
        if (result != null) #result: result
      }));
  @override
  DeviceActivationResponseModel $make(CopyWithData data) =>
      DeviceActivationResponseModel(
          branch: data.get(#branch, or: $value.branch),
          device: data.get(#device, or: $value.device),
          result: data.get(#result, or: $value.result));

  @override
  DeviceActivationResponseModelCopyWith<$R2, DeviceActivationResponseModel,
      $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _DeviceActivationResponseModelCopyWithImpl($value, $cast, t);
}

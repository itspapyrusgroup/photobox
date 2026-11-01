// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'system_status_model.dart';

class CameraStatusMapper extends EnumMapper<CameraStatus> {
  CameraStatusMapper._();

  static CameraStatusMapper? _instance;
  static CameraStatusMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CameraStatusMapper._());
    }
    return _instance!;
  }

  static CameraStatus fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  CameraStatus decode(dynamic value) {
    switch (value) {
      case 'CONNECTED':
        return CameraStatus.connected;
      case 'DISCONNECTED':
        return CameraStatus.disconnected;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(CameraStatus self) {
    switch (self) {
      case CameraStatus.connected:
        return 'CONNECTED';
      case CameraStatus.disconnected:
        return 'DISCONNECTED';
    }
  }
}

extension CameraStatusMapperExtension on CameraStatus {
  String toValue() {
    CameraStatusMapper.ensureInitialized();
    return MapperContainer.globals.toValue<CameraStatus>(this) as String;
  }
}

class SystemStatusModelMapper extends ClassMapperBase<SystemStatusModel> {
  SystemStatusModelMapper._();

  static SystemStatusModelMapper? _instance;
  static SystemStatusModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = SystemStatusModelMapper._());
      CameraStatusMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'SystemStatusModel';

  static int _$deviceId(SystemStatusModel v) => v.deviceId;
  static const Field<SystemStatusModel, int> _f$deviceId =
      Field('deviceId', _$deviceId, key: 'device_id');
  static String _$ipService(SystemStatusModel v) => v.ipService;
  static const Field<SystemStatusModel, String> _f$ipService =
      Field('ipService', _$ipService, key: 'ip_service');
  static CameraStatus _$cameraStatus(SystemStatusModel v) => v.cameraStatus;
  static const Field<SystemStatusModel, CameraStatus> _f$cameraStatus =
      Field('cameraStatus', _$cameraStatus, key: 'camera_status');
  static bool _$hasPrinter(SystemStatusModel v) => v.hasPrinter;
  static const Field<SystemStatusModel, bool> _f$hasPrinter =
      Field('hasPrinter', _$hasPrinter, key: 'has_printer');
  static double _$cpuUsage(SystemStatusModel v) => v.cpuUsage;
  static const Field<SystemStatusModel, double> _f$cpuUsage =
      Field('cpuUsage', _$cpuUsage, key: 'cpu_usage');
  static double _$memoryUsage(SystemStatusModel v) => v.memoryUsage;
  static const Field<SystemStatusModel, double> _f$memoryUsage =
      Field('memoryUsage', _$memoryUsage, key: 'memory_usage');
  static double _$diskUsage(SystemStatusModel v) => v.diskUsage;
  static const Field<SystemStatusModel, double> _f$diskUsage =
      Field('diskUsage', _$diskUsage, key: 'disk_usage');
  static bool _$localNetwork(SystemStatusModel v) => v.localNetwork;
  static const Field<SystemStatusModel, bool> _f$localNetwork =
      Field('localNetwork', _$localNetwork, key: 'local_network');
  static bool _$hasInternet(SystemStatusModel v) => v.hasInternet;
  static const Field<SystemStatusModel, bool> _f$hasInternet =
      Field('hasInternet', _$hasInternet, key: 'has_internet');

  @override
  final MappableFields<SystemStatusModel> fields = const {
    #deviceId: _f$deviceId,
    #ipService: _f$ipService,
    #cameraStatus: _f$cameraStatus,
    #hasPrinter: _f$hasPrinter,
    #cpuUsage: _f$cpuUsage,
    #memoryUsage: _f$memoryUsage,
    #diskUsage: _f$diskUsage,
    #localNetwork: _f$localNetwork,
    #hasInternet: _f$hasInternet,
  };

  static SystemStatusModel _instantiate(DecodingData data) {
    return SystemStatusModel(
        deviceId: data.dec(_f$deviceId),
        ipService: data.dec(_f$ipService),
        cameraStatus: data.dec(_f$cameraStatus),
        hasPrinter: data.dec(_f$hasPrinter),
        cpuUsage: data.dec(_f$cpuUsage),
        memoryUsage: data.dec(_f$memoryUsage),
        diskUsage: data.dec(_f$diskUsage),
        localNetwork: data.dec(_f$localNetwork),
        hasInternet: data.dec(_f$hasInternet));
  }

  @override
  final Function instantiate = _instantiate;

  static SystemStatusModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<SystemStatusModel>(map);
  }

  static SystemStatusModel fromJson(String json) {
    return ensureInitialized().decodeJson<SystemStatusModel>(json);
  }
}

mixin SystemStatusModelMappable {
  String toJson() {
    return SystemStatusModelMapper.ensureInitialized()
        .encodeJson<SystemStatusModel>(this as SystemStatusModel);
  }

  Map<String, dynamic> toMap() {
    return SystemStatusModelMapper.ensureInitialized()
        .encodeMap<SystemStatusModel>(this as SystemStatusModel);
  }

  SystemStatusModelCopyWith<SystemStatusModel, SystemStatusModel,
          SystemStatusModel>
      get copyWith => _SystemStatusModelCopyWithImpl(
          this as SystemStatusModel, $identity, $identity);
  @override
  String toString() {
    return SystemStatusModelMapper.ensureInitialized()
        .stringifyValue(this as SystemStatusModel);
  }

  @override
  bool operator ==(Object other) {
    return SystemStatusModelMapper.ensureInitialized()
        .equalsValue(this as SystemStatusModel, other);
  }

  @override
  int get hashCode {
    return SystemStatusModelMapper.ensureInitialized()
        .hashValue(this as SystemStatusModel);
  }
}

extension SystemStatusModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, SystemStatusModel, $Out> {
  SystemStatusModelCopyWith<$R, SystemStatusModel, $Out>
      get $asSystemStatusModel =>
          $base.as((v, t, t2) => _SystemStatusModelCopyWithImpl(v, t, t2));
}

abstract class SystemStatusModelCopyWith<$R, $In extends SystemStatusModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {int? deviceId,
      String? ipService,
      CameraStatus? cameraStatus,
      bool? hasPrinter,
      double? cpuUsage,
      double? memoryUsage,
      double? diskUsage,
      bool? localNetwork,
      bool? hasInternet});
  SystemStatusModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _SystemStatusModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, SystemStatusModel, $Out>
    implements SystemStatusModelCopyWith<$R, SystemStatusModel, $Out> {
  _SystemStatusModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<SystemStatusModel> $mapper =
      SystemStatusModelMapper.ensureInitialized();
  @override
  $R call(
          {int? deviceId,
          String? ipService,
          CameraStatus? cameraStatus,
          bool? hasPrinter,
          double? cpuUsage,
          double? memoryUsage,
          double? diskUsage,
          bool? localNetwork,
          bool? hasInternet}) =>
      $apply(FieldCopyWithData({
        if (deviceId != null) #deviceId: deviceId,
        if (ipService != null) #ipService: ipService,
        if (cameraStatus != null) #cameraStatus: cameraStatus,
        if (hasPrinter != null) #hasPrinter: hasPrinter,
        if (cpuUsage != null) #cpuUsage: cpuUsage,
        if (memoryUsage != null) #memoryUsage: memoryUsage,
        if (diskUsage != null) #diskUsage: diskUsage,
        if (localNetwork != null) #localNetwork: localNetwork,
        if (hasInternet != null) #hasInternet: hasInternet
      }));
  @override
  SystemStatusModel $make(CopyWithData data) => SystemStatusModel(
      deviceId: data.get(#deviceId, or: $value.deviceId),
      ipService: data.get(#ipService, or: $value.ipService),
      cameraStatus: data.get(#cameraStatus, or: $value.cameraStatus),
      hasPrinter: data.get(#hasPrinter, or: $value.hasPrinter),
      cpuUsage: data.get(#cpuUsage, or: $value.cpuUsage),
      memoryUsage: data.get(#memoryUsage, or: $value.memoryUsage),
      diskUsage: data.get(#diskUsage, or: $value.diskUsage),
      localNetwork: data.get(#localNetwork, or: $value.localNetwork),
      hasInternet: data.get(#hasInternet, or: $value.hasInternet));

  @override
  SystemStatusModelCopyWith<$R2, SystemStatusModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _SystemStatusModelCopyWithImpl($value, $cast, t);
}

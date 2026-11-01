// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'camera_status_model.dart';

class CameraStatusModelMapper extends ClassMapperBase<CameraStatusModel> {
  CameraStatusModelMapper._();

  static CameraStatusModelMapper? _instance;
  static CameraStatusModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CameraStatusModelMapper._());
      CameraModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'CameraStatusModel';

  static CameraModel _$camera(CameraStatusModel v) => v.camera;
  static const Field<CameraStatusModel, CameraModel> _f$camera =
      Field('camera', _$camera);
  static bool _$connected(CameraStatusModel v) => v.connected;
  static const Field<CameraStatusModel, bool> _f$connected =
      Field('connected', _$connected);

  @override
  final MappableFields<CameraStatusModel> fields = const {
    #camera: _f$camera,
    #connected: _f$connected,
  };

  static CameraStatusModel _instantiate(DecodingData data) {
    return CameraStatusModel(
        camera: data.dec(_f$camera), connected: data.dec(_f$connected));
  }

  @override
  final Function instantiate = _instantiate;

  static CameraStatusModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CameraStatusModel>(map);
  }

  static CameraStatusModel fromJson(String json) {
    return ensureInitialized().decodeJson<CameraStatusModel>(json);
  }
}

mixin CameraStatusModelMappable {
  String toJson() {
    return CameraStatusModelMapper.ensureInitialized()
        .encodeJson<CameraStatusModel>(this as CameraStatusModel);
  }

  Map<String, dynamic> toMap() {
    return CameraStatusModelMapper.ensureInitialized()
        .encodeMap<CameraStatusModel>(this as CameraStatusModel);
  }

  CameraStatusModelCopyWith<CameraStatusModel, CameraStatusModel,
          CameraStatusModel>
      get copyWith => _CameraStatusModelCopyWithImpl(
          this as CameraStatusModel, $identity, $identity);
  @override
  String toString() {
    return CameraStatusModelMapper.ensureInitialized()
        .stringifyValue(this as CameraStatusModel);
  }

  @override
  bool operator ==(Object other) {
    return CameraStatusModelMapper.ensureInitialized()
        .equalsValue(this as CameraStatusModel, other);
  }

  @override
  int get hashCode {
    return CameraStatusModelMapper.ensureInitialized()
        .hashValue(this as CameraStatusModel);
  }
}

extension CameraStatusModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CameraStatusModel, $Out> {
  CameraStatusModelCopyWith<$R, CameraStatusModel, $Out>
      get $asCameraStatusModel =>
          $base.as((v, t, t2) => _CameraStatusModelCopyWithImpl(v, t, t2));
}

abstract class CameraStatusModelCopyWith<$R, $In extends CameraStatusModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  CameraModelCopyWith<$R, CameraModel, CameraModel> get camera;
  $R call({CameraModel? camera, bool? connected});
  CameraStatusModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _CameraStatusModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CameraStatusModel, $Out>
    implements CameraStatusModelCopyWith<$R, CameraStatusModel, $Out> {
  _CameraStatusModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CameraStatusModel> $mapper =
      CameraStatusModelMapper.ensureInitialized();
  @override
  CameraModelCopyWith<$R, CameraModel, CameraModel> get camera =>
      $value.camera.copyWith.$chain((v) => call(camera: v));
  @override
  $R call({CameraModel? camera, bool? connected}) => $apply(FieldCopyWithData({
        if (camera != null) #camera: camera,
        if (connected != null) #connected: connected
      }));
  @override
  CameraStatusModel $make(CopyWithData data) => CameraStatusModel(
      camera: data.get(#camera, or: $value.camera),
      connected: data.get(#connected, or: $value.connected));

  @override
  CameraStatusModelCopyWith<$R2, CameraStatusModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _CameraStatusModelCopyWithImpl($value, $cast, t);
}

class CameraModelMapper extends ClassMapperBase<CameraModel> {
  CameraModelMapper._();

  static CameraModelMapper? _instance;
  static CameraModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CameraModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'CameraModel';

  static String _$storageDevicesSummary(CameraModel v) =>
      v.storageDevicesSummary;
  static const Field<CameraModel, String> _f$storageDevicesSummary = Field(
      'storageDevicesSummary', _$storageDevicesSummary,
      key: 'storage_devices_summary');
  static String _$devicePropertySummary(CameraModel v) =>
      v.devicePropertySummary;
  static const Field<CameraModel, String> _f$devicePropertySummary = Field(
      'devicePropertySummary', _$devicePropertySummary,
      key: 'device_property_summary');
  static String _$vendorExtensionId(CameraModel v) => v.vendorExtensionId;
  static const Field<CameraModel, String> _f$vendorExtensionId = Field(
      'vendorExtensionId', _$vendorExtensionId,
      key: 'vendor_extension_id');
  static String _$displayFormats(CameraModel v) => v.displayFormats;
  static const Field<CameraModel, String> _f$displayFormats =
      Field('displayFormats', _$displayFormats, key: 'display_formats');
  static String _$serialNumber(CameraModel v) => v.serialNumber;
  static const Field<CameraModel, String> _f$serialNumber =
      Field('serialNumber', _$serialNumber, key: 'serial_number');
  static String _$version(CameraModel v) => v.version;
  static const Field<CameraModel, String> _f$version =
      Field('version', _$version);
  static String _$vendorExtensionDescription(CameraModel v) =>
      v.vendorExtensionDescription;
  static const Field<CameraModel, String> _f$vendorExtensionDescription = Field(
      'vendorExtensionDescription', _$vendorExtensionDescription,
      key: 'vendor_extension_description');
  static String _$manufacturer(CameraModel v) => v.manufacturer;
  static const Field<CameraModel, String> _f$manufacturer =
      Field('manufacturer', _$manufacturer);
  static String _$deviceCapabilities(CameraModel v) => v.deviceCapabilities;
  static const Field<CameraModel, String> _f$deviceCapabilities = Field(
      'deviceCapabilities', _$deviceCapabilities,
      key: 'device_capabilities');
  static String _$model(CameraModel v) => v.model;
  static const Field<CameraModel, String> _f$model = Field('model', _$model);
  static String _$captureFormats(CameraModel v) => v.captureFormats;
  static const Field<CameraModel, String> _f$captureFormats =
      Field('captureFormats', _$captureFormats, key: 'capture_formats');

  @override
  final MappableFields<CameraModel> fields = const {
    #storageDevicesSummary: _f$storageDevicesSummary,
    #devicePropertySummary: _f$devicePropertySummary,
    #vendorExtensionId: _f$vendorExtensionId,
    #displayFormats: _f$displayFormats,
    #serialNumber: _f$serialNumber,
    #version: _f$version,
    #vendorExtensionDescription: _f$vendorExtensionDescription,
    #manufacturer: _f$manufacturer,
    #deviceCapabilities: _f$deviceCapabilities,
    #model: _f$model,
    #captureFormats: _f$captureFormats,
  };

  static CameraModel _instantiate(DecodingData data) {
    return CameraModel(
        storageDevicesSummary: data.dec(_f$storageDevicesSummary),
        devicePropertySummary: data.dec(_f$devicePropertySummary),
        vendorExtensionId: data.dec(_f$vendorExtensionId),
        displayFormats: data.dec(_f$displayFormats),
        serialNumber: data.dec(_f$serialNumber),
        version: data.dec(_f$version),
        vendorExtensionDescription: data.dec(_f$vendorExtensionDescription),
        manufacturer: data.dec(_f$manufacturer),
        deviceCapabilities: data.dec(_f$deviceCapabilities),
        model: data.dec(_f$model),
        captureFormats: data.dec(_f$captureFormats));
  }

  @override
  final Function instantiate = _instantiate;

  static CameraModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CameraModel>(map);
  }

  static CameraModel fromJson(String json) {
    return ensureInitialized().decodeJson<CameraModel>(json);
  }
}

mixin CameraModelMappable {
  String toJson() {
    return CameraModelMapper.ensureInitialized()
        .encodeJson<CameraModel>(this as CameraModel);
  }

  Map<String, dynamic> toMap() {
    return CameraModelMapper.ensureInitialized()
        .encodeMap<CameraModel>(this as CameraModel);
  }

  CameraModelCopyWith<CameraModel, CameraModel, CameraModel> get copyWith =>
      _CameraModelCopyWithImpl(this as CameraModel, $identity, $identity);
  @override
  String toString() {
    return CameraModelMapper.ensureInitialized()
        .stringifyValue(this as CameraModel);
  }

  @override
  bool operator ==(Object other) {
    return CameraModelMapper.ensureInitialized()
        .equalsValue(this as CameraModel, other);
  }

  @override
  int get hashCode {
    return CameraModelMapper.ensureInitialized().hashValue(this as CameraModel);
  }
}

extension CameraModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CameraModel, $Out> {
  CameraModelCopyWith<$R, CameraModel, $Out> get $asCameraModel =>
      $base.as((v, t, t2) => _CameraModelCopyWithImpl(v, t, t2));
}

abstract class CameraModelCopyWith<$R, $In extends CameraModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? storageDevicesSummary,
      String? devicePropertySummary,
      String? vendorExtensionId,
      String? displayFormats,
      String? serialNumber,
      String? version,
      String? vendorExtensionDescription,
      String? manufacturer,
      String? deviceCapabilities,
      String? model,
      String? captureFormats});
  CameraModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _CameraModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CameraModel, $Out>
    implements CameraModelCopyWith<$R, CameraModel, $Out> {
  _CameraModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CameraModel> $mapper =
      CameraModelMapper.ensureInitialized();
  @override
  $R call(
          {String? storageDevicesSummary,
          String? devicePropertySummary,
          String? vendorExtensionId,
          String? displayFormats,
          String? serialNumber,
          String? version,
          String? vendorExtensionDescription,
          String? manufacturer,
          String? deviceCapabilities,
          String? model,
          String? captureFormats}) =>
      $apply(FieldCopyWithData({
        if (storageDevicesSummary != null)
          #storageDevicesSummary: storageDevicesSummary,
        if (devicePropertySummary != null)
          #devicePropertySummary: devicePropertySummary,
        if (vendorExtensionId != null) #vendorExtensionId: vendorExtensionId,
        if (displayFormats != null) #displayFormats: displayFormats,
        if (serialNumber != null) #serialNumber: serialNumber,
        if (version != null) #version: version,
        if (vendorExtensionDescription != null)
          #vendorExtensionDescription: vendorExtensionDescription,
        if (manufacturer != null) #manufacturer: manufacturer,
        if (deviceCapabilities != null) #deviceCapabilities: deviceCapabilities,
        if (model != null) #model: model,
        if (captureFormats != null) #captureFormats: captureFormats
      }));
  @override
  CameraModel $make(CopyWithData data) => CameraModel(
      storageDevicesSummary:
          data.get(#storageDevicesSummary, or: $value.storageDevicesSummary),
      devicePropertySummary:
          data.get(#devicePropertySummary, or: $value.devicePropertySummary),
      vendorExtensionId:
          data.get(#vendorExtensionId, or: $value.vendorExtensionId),
      displayFormats: data.get(#displayFormats, or: $value.displayFormats),
      serialNumber: data.get(#serialNumber, or: $value.serialNumber),
      version: data.get(#version, or: $value.version),
      vendorExtensionDescription: data.get(#vendorExtensionDescription,
          or: $value.vendorExtensionDescription),
      manufacturer: data.get(#manufacturer, or: $value.manufacturer),
      deviceCapabilities:
          data.get(#deviceCapabilities, or: $value.deviceCapabilities),
      model: data.get(#model, or: $value.model),
      captureFormats: data.get(#captureFormats, or: $value.captureFormats));

  @override
  CameraModelCopyWith<$R2, CameraModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _CameraModelCopyWithImpl($value, $cast, t);
}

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
      CameraModelMapper.ensureInitialized();
      PrinterModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'DeviceModel';

  static int _$id(DeviceModel v) => v.id;
  static const Field<DeviceModel, int> _f$id = Field('id', _$id);
  static String _$name(DeviceModel v) => v.name;
  static const Field<DeviceModel, String> _f$name = Field('name', _$name);

  @override
  final MappableFields<DeviceModel> fields = const {
    #id: _f$id,
    #name: _f$name,
  };

  static DeviceModel _instantiate(DecodingData data) {
    throw MapperException.missingConstructor('DeviceModel');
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
  String toJson();
  Map<String, dynamic> toMap();
  DeviceModelCopyWith<DeviceModel, DeviceModel, DeviceModel> get copyWith;
}

abstract class DeviceModelCopyWith<$R, $In extends DeviceModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? id, String? name});
  DeviceModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class CameraModelMapper extends ClassMapperBase<CameraModel> {
  CameraModelMapper._();

  static CameraModelMapper? _instance;
  static CameraModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CameraModelMapper._());
      DeviceModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'CameraModel';

  static int _$id(CameraModel v) => v.id;
  static const Field<CameraModel, int> _f$id = Field('id', _$id);
  static String _$name(CameraModel v) => v.name;
  static const Field<CameraModel, String> _f$name = Field('name', _$name);

  @override
  final MappableFields<CameraModel> fields = const {
    #id: _f$id,
    #name: _f$name,
  };

  static CameraModel _instantiate(DecodingData data) {
    return CameraModel(id: data.dec(_f$id), name: data.dec(_f$name));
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
    implements DeviceModelCopyWith<$R, $In, $Out> {
  @override
  $R call({int? id, String? name});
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
  $R call({int? id, String? name}) => $apply(FieldCopyWithData(
      {if (id != null) #id: id, if (name != null) #name: name}));
  @override
  CameraModel $make(CopyWithData data) => CameraModel(
      id: data.get(#id, or: $value.id), name: data.get(#name, or: $value.name));

  @override
  CameraModelCopyWith<$R2, CameraModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _CameraModelCopyWithImpl($value, $cast, t);
}

class PrinterModelMapper extends ClassMapperBase<PrinterModel> {
  PrinterModelMapper._();

  static PrinterModelMapper? _instance;
  static PrinterModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PrinterModelMapper._());
      DeviceModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PrinterModel';

  static int _$id(PrinterModel v) => v.id;
  static const Field<PrinterModel, int> _f$id = Field('id', _$id);
  static String _$name(PrinterModel v) => v.name;
  static const Field<PrinterModel, String> _f$name = Field('name', _$name);

  @override
  final MappableFields<PrinterModel> fields = const {
    #id: _f$id,
    #name: _f$name,
  };

  static PrinterModel _instantiate(DecodingData data) {
    return PrinterModel(id: data.dec(_f$id), name: data.dec(_f$name));
  }

  @override
  final Function instantiate = _instantiate;

  static PrinterModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PrinterModel>(map);
  }

  static PrinterModel fromJson(String json) {
    return ensureInitialized().decodeJson<PrinterModel>(json);
  }
}

mixin PrinterModelMappable {
  String toJson() {
    return PrinterModelMapper.ensureInitialized()
        .encodeJson<PrinterModel>(this as PrinterModel);
  }

  Map<String, dynamic> toMap() {
    return PrinterModelMapper.ensureInitialized()
        .encodeMap<PrinterModel>(this as PrinterModel);
  }

  PrinterModelCopyWith<PrinterModel, PrinterModel, PrinterModel> get copyWith =>
      _PrinterModelCopyWithImpl(this as PrinterModel, $identity, $identity);
  @override
  String toString() {
    return PrinterModelMapper.ensureInitialized()
        .stringifyValue(this as PrinterModel);
  }

  @override
  bool operator ==(Object other) {
    return PrinterModelMapper.ensureInitialized()
        .equalsValue(this as PrinterModel, other);
  }

  @override
  int get hashCode {
    return PrinterModelMapper.ensureInitialized()
        .hashValue(this as PrinterModel);
  }
}

extension PrinterModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PrinterModel, $Out> {
  PrinterModelCopyWith<$R, PrinterModel, $Out> get $asPrinterModel =>
      $base.as((v, t, t2) => _PrinterModelCopyWithImpl(v, t, t2));
}

abstract class PrinterModelCopyWith<$R, $In extends PrinterModel, $Out>
    implements DeviceModelCopyWith<$R, $In, $Out> {
  @override
  $R call({int? id, String? name});
  PrinterModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _PrinterModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PrinterModel, $Out>
    implements PrinterModelCopyWith<$R, PrinterModel, $Out> {
  _PrinterModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PrinterModel> $mapper =
      PrinterModelMapper.ensureInitialized();
  @override
  $R call({int? id, String? name}) => $apply(FieldCopyWithData(
      {if (id != null) #id: id, if (name != null) #name: name}));
  @override
  PrinterModel $make(CopyWithData data) => PrinterModel(
      id: data.get(#id, or: $value.id), name: data.get(#name, or: $value.name));

  @override
  PrinterModelCopyWith<$R2, PrinterModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PrinterModelCopyWithImpl($value, $cast, t);
}

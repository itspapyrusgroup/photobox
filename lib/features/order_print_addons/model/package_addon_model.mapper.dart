// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'package_addon_model.dart';

class AddonTypeMapper extends EnumMapper<AddonType> {
  AddonTypeMapper._();

  static AddonTypeMapper? _instance;
  static AddonTypeMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AddonTypeMapper._());
    }
    return _instance!;
  }

  static AddonType fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  AddonType decode(dynamic value) {
    switch (value) {
      case 'PRINT':
        return AddonType.print;
      case 'TIMER_EDITING':
        return AddonType.timerEditing;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(AddonType self) {
    switch (self) {
      case AddonType.print:
        return 'PRINT';
      case AddonType.timerEditing:
        return 'TIMER_EDITING';
    }
  }
}

extension AddonTypeMapperExtension on AddonType {
  String toValue() {
    AddonTypeMapper.ensureInitialized();
    return MapperContainer.globals.toValue<AddonType>(this) as String;
  }
}

class PackageAddonModelMapper extends ClassMapperBase<PackageAddonModel> {
  PackageAddonModelMapper._();

  static PackageAddonModelMapper? _instance;
  static PackageAddonModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PackageAddonModelMapper._());
      AddonsModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PackageAddonModel';

  static AddonsModel _$addons(PackageAddonModel v) => v.addons;
  static const Field<PackageAddonModel, AddonsModel> _f$addons =
      Field('addons', _$addons);

  @override
  final MappableFields<PackageAddonModel> fields = const {
    #addons: _f$addons,
  };

  static PackageAddonModel _instantiate(DecodingData data) {
    return PackageAddonModel(addons: data.dec(_f$addons));
  }

  @override
  final Function instantiate = _instantiate;

  static PackageAddonModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PackageAddonModel>(map);
  }

  static PackageAddonModel fromJson(String json) {
    return ensureInitialized().decodeJson<PackageAddonModel>(json);
  }
}

mixin PackageAddonModelMappable {
  String toJson() {
    return PackageAddonModelMapper.ensureInitialized()
        .encodeJson<PackageAddonModel>(this as PackageAddonModel);
  }

  Map<String, dynamic> toMap() {
    return PackageAddonModelMapper.ensureInitialized()
        .encodeMap<PackageAddonModel>(this as PackageAddonModel);
  }

  PackageAddonModelCopyWith<PackageAddonModel, PackageAddonModel,
          PackageAddonModel>
      get copyWith => _PackageAddonModelCopyWithImpl(
          this as PackageAddonModel, $identity, $identity);
  @override
  String toString() {
    return PackageAddonModelMapper.ensureInitialized()
        .stringifyValue(this as PackageAddonModel);
  }

  @override
  bool operator ==(Object other) {
    return PackageAddonModelMapper.ensureInitialized()
        .equalsValue(this as PackageAddonModel, other);
  }

  @override
  int get hashCode {
    return PackageAddonModelMapper.ensureInitialized()
        .hashValue(this as PackageAddonModel);
  }
}

extension PackageAddonModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PackageAddonModel, $Out> {
  PackageAddonModelCopyWith<$R, PackageAddonModel, $Out>
      get $asPackageAddonModel =>
          $base.as((v, t, t2) => _PackageAddonModelCopyWithImpl(v, t, t2));
}

abstract class PackageAddonModelCopyWith<$R, $In extends PackageAddonModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  AddonsModelCopyWith<$R, AddonsModel, AddonsModel> get addons;
  $R call({AddonsModel? addons});
  PackageAddonModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PackageAddonModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PackageAddonModel, $Out>
    implements PackageAddonModelCopyWith<$R, PackageAddonModel, $Out> {
  _PackageAddonModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PackageAddonModel> $mapper =
      PackageAddonModelMapper.ensureInitialized();
  @override
  AddonsModelCopyWith<$R, AddonsModel, AddonsModel> get addons =>
      $value.addons.copyWith.$chain((v) => call(addons: v));
  @override
  $R call({AddonsModel? addons}) =>
      $apply(FieldCopyWithData({if (addons != null) #addons: addons}));
  @override
  PackageAddonModel $make(CopyWithData data) =>
      PackageAddonModel(addons: data.get(#addons, or: $value.addons));

  @override
  PackageAddonModelCopyWith<$R2, PackageAddonModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PackageAddonModelCopyWithImpl($value, $cast, t);
}

class AddonsModelMapper extends ClassMapperBase<AddonsModel> {
  AddonsModelMapper._();

  static AddonsModelMapper? _instance;
  static AddonsModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AddonsModelMapper._());
      AddonsDataModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'AddonsModel';

  static AddonsDataModel _$data(AddonsModel v) => v.data;
  static const Field<AddonsModel, AddonsDataModel> _f$data =
      Field('data', _$data);

  @override
  final MappableFields<AddonsModel> fields = const {
    #data: _f$data,
  };

  static AddonsModel _instantiate(DecodingData data) {
    return AddonsModel(data: data.dec(_f$data));
  }

  @override
  final Function instantiate = _instantiate;

  static AddonsModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AddonsModel>(map);
  }

  static AddonsModel fromJson(String json) {
    return ensureInitialized().decodeJson<AddonsModel>(json);
  }
}

mixin AddonsModelMappable {
  String toJson() {
    return AddonsModelMapper.ensureInitialized()
        .encodeJson<AddonsModel>(this as AddonsModel);
  }

  Map<String, dynamic> toMap() {
    return AddonsModelMapper.ensureInitialized()
        .encodeMap<AddonsModel>(this as AddonsModel);
  }

  AddonsModelCopyWith<AddonsModel, AddonsModel, AddonsModel> get copyWith =>
      _AddonsModelCopyWithImpl(this as AddonsModel, $identity, $identity);
  @override
  String toString() {
    return AddonsModelMapper.ensureInitialized()
        .stringifyValue(this as AddonsModel);
  }

  @override
  bool operator ==(Object other) {
    return AddonsModelMapper.ensureInitialized()
        .equalsValue(this as AddonsModel, other);
  }

  @override
  int get hashCode {
    return AddonsModelMapper.ensureInitialized().hashValue(this as AddonsModel);
  }
}

extension AddonsModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, AddonsModel, $Out> {
  AddonsModelCopyWith<$R, AddonsModel, $Out> get $asAddonsModel =>
      $base.as((v, t, t2) => _AddonsModelCopyWithImpl(v, t, t2));
}

abstract class AddonsModelCopyWith<$R, $In extends AddonsModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  AddonsDataModelCopyWith<$R, AddonsDataModel, AddonsDataModel> get data;
  $R call({AddonsDataModel? data});
  AddonsModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _AddonsModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AddonsModel, $Out>
    implements AddonsModelCopyWith<$R, AddonsModel, $Out> {
  _AddonsModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AddonsModel> $mapper =
      AddonsModelMapper.ensureInitialized();
  @override
  AddonsDataModelCopyWith<$R, AddonsDataModel, AddonsDataModel> get data =>
      $value.data.copyWith.$chain((v) => call(data: v));
  @override
  $R call({AddonsDataModel? data}) =>
      $apply(FieldCopyWithData({if (data != null) #data: data}));
  @override
  AddonsModel $make(CopyWithData data) =>
      AddonsModel(data: data.get(#data, or: $value.data));

  @override
  AddonsModelCopyWith<$R2, AddonsModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _AddonsModelCopyWithImpl($value, $cast, t);
}

class AddonsDataModelMapper extends ClassMapperBase<AddonsDataModel> {
  AddonsDataModelMapper._();

  static AddonsDataModelMapper? _instance;
  static AddonsDataModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AddonsDataModelMapper._());
      PrintTypeMapper.ensureInitialized();
      AddonTypeMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'AddonsDataModel';

  static String _$description(AddonsDataModel v) => v.description;
  static const Field<AddonsDataModel, String> _f$description =
      Field('description', _$description);
  static String _$id(AddonsDataModel v) => v.id;
  static const Field<AddonsDataModel, String> _f$id = Field('id', _$id);
  static String _$name(AddonsDataModel v) => v.name;
  static const Field<AddonsDataModel, String> _f$name = Field('name', _$name);
  static int _$price(AddonsDataModel v) => v.price;
  static const Field<AddonsDataModel, int> _f$price = Field('price', _$price);
  static PrintType _$printType(AddonsDataModel v) => v.printType;
  static const Field<AddonsDataModel, PrintType> _f$printType =
      Field('printType', _$printType, key: 'print_type');
  static int _$quantity(AddonsDataModel v) => v.quantity;
  static const Field<AddonsDataModel, int> _f$quantity =
      Field('quantity', _$quantity);
  static AddonType _$type(AddonsDataModel v) => v.type;
  static const Field<AddonsDataModel, AddonType> _f$type =
      Field('type', _$type);

  @override
  final MappableFields<AddonsDataModel> fields = const {
    #description: _f$description,
    #id: _f$id,
    #name: _f$name,
    #price: _f$price,
    #printType: _f$printType,
    #quantity: _f$quantity,
    #type: _f$type,
  };

  static AddonsDataModel _instantiate(DecodingData data) {
    return AddonsDataModel(
        description: data.dec(_f$description),
        id: data.dec(_f$id),
        name: data.dec(_f$name),
        price: data.dec(_f$price),
        printType: data.dec(_f$printType),
        quantity: data.dec(_f$quantity),
        type: data.dec(_f$type));
  }

  @override
  final Function instantiate = _instantiate;

  static AddonsDataModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AddonsDataModel>(map);
  }

  static AddonsDataModel fromJson(String json) {
    return ensureInitialized().decodeJson<AddonsDataModel>(json);
  }
}

mixin AddonsDataModelMappable {
  String toJson() {
    return AddonsDataModelMapper.ensureInitialized()
        .encodeJson<AddonsDataModel>(this as AddonsDataModel);
  }

  Map<String, dynamic> toMap() {
    return AddonsDataModelMapper.ensureInitialized()
        .encodeMap<AddonsDataModel>(this as AddonsDataModel);
  }

  AddonsDataModelCopyWith<AddonsDataModel, AddonsDataModel, AddonsDataModel>
      get copyWith => _AddonsDataModelCopyWithImpl(
          this as AddonsDataModel, $identity, $identity);
  @override
  String toString() {
    return AddonsDataModelMapper.ensureInitialized()
        .stringifyValue(this as AddonsDataModel);
  }

  @override
  bool operator ==(Object other) {
    return AddonsDataModelMapper.ensureInitialized()
        .equalsValue(this as AddonsDataModel, other);
  }

  @override
  int get hashCode {
    return AddonsDataModelMapper.ensureInitialized()
        .hashValue(this as AddonsDataModel);
  }
}

extension AddonsDataModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, AddonsDataModel, $Out> {
  AddonsDataModelCopyWith<$R, AddonsDataModel, $Out> get $asAddonsDataModel =>
      $base.as((v, t, t2) => _AddonsDataModelCopyWithImpl(v, t, t2));
}

abstract class AddonsDataModelCopyWith<$R, $In extends AddonsDataModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? description,
      String? id,
      String? name,
      int? price,
      PrintType? printType,
      int? quantity,
      AddonType? type});
  AddonsDataModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _AddonsDataModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AddonsDataModel, $Out>
    implements AddonsDataModelCopyWith<$R, AddonsDataModel, $Out> {
  _AddonsDataModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AddonsDataModel> $mapper =
      AddonsDataModelMapper.ensureInitialized();
  @override
  $R call(
          {String? description,
          String? id,
          String? name,
          int? price,
          PrintType? printType,
          int? quantity,
          AddonType? type}) =>
      $apply(FieldCopyWithData({
        if (description != null) #description: description,
        if (id != null) #id: id,
        if (name != null) #name: name,
        if (price != null) #price: price,
        if (printType != null) #printType: printType,
        if (quantity != null) #quantity: quantity,
        if (type != null) #type: type
      }));
  @override
  AddonsDataModel $make(CopyWithData data) => AddonsDataModel(
      description: data.get(#description, or: $value.description),
      id: data.get(#id, or: $value.id),
      name: data.get(#name, or: $value.name),
      price: data.get(#price, or: $value.price),
      printType: data.get(#printType, or: $value.printType),
      quantity: data.get(#quantity, or: $value.quantity),
      type: data.get(#type, or: $value.type));

  @override
  AddonsDataModelCopyWith<$R2, AddonsDataModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _AddonsDataModelCopyWithImpl($value, $cast, t);
}

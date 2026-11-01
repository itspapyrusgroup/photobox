// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'booth_configuration_model.dart';

class BoothConfigurationModelMapper
    extends ClassMapperBase<BoothConfigurationModel> {
  BoothConfigurationModelMapper._();

  static BoothConfigurationModelMapper? _instance;
  static BoothConfigurationModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = BoothConfigurationModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'BoothConfigurationModel';

  static String _$boothName(BoothConfigurationModel v) => v.boothName;
  static const Field<BoothConfigurationModel, String> _f$boothName =
      Field('boothName', _$boothName, key: 'booth_name');

  @override
  final MappableFields<BoothConfigurationModel> fields = const {
    #boothName: _f$boothName,
  };

  static BoothConfigurationModel _instantiate(DecodingData data) {
    return BoothConfigurationModel(boothName: data.dec(_f$boothName));
  }

  @override
  final Function instantiate = _instantiate;

  static BoothConfigurationModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<BoothConfigurationModel>(map);
  }

  static BoothConfigurationModel fromJson(String json) {
    return ensureInitialized().decodeJson<BoothConfigurationModel>(json);
  }
}

mixin BoothConfigurationModelMappable {
  String toJson() {
    return BoothConfigurationModelMapper.ensureInitialized()
        .encodeJson<BoothConfigurationModel>(this as BoothConfigurationModel);
  }

  Map<String, dynamic> toMap() {
    return BoothConfigurationModelMapper.ensureInitialized()
        .encodeMap<BoothConfigurationModel>(this as BoothConfigurationModel);
  }

  BoothConfigurationModelCopyWith<BoothConfigurationModel,
          BoothConfigurationModel, BoothConfigurationModel>
      get copyWith => _BoothConfigurationModelCopyWithImpl(
          this as BoothConfigurationModel, $identity, $identity);
  @override
  String toString() {
    return BoothConfigurationModelMapper.ensureInitialized()
        .stringifyValue(this as BoothConfigurationModel);
  }

  @override
  bool operator ==(Object other) {
    return BoothConfigurationModelMapper.ensureInitialized()
        .equalsValue(this as BoothConfigurationModel, other);
  }

  @override
  int get hashCode {
    return BoothConfigurationModelMapper.ensureInitialized()
        .hashValue(this as BoothConfigurationModel);
  }
}

extension BoothConfigurationModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, BoothConfigurationModel, $Out> {
  BoothConfigurationModelCopyWith<$R, BoothConfigurationModel, $Out>
      get $asBoothConfigurationModel => $base
          .as((v, t, t2) => _BoothConfigurationModelCopyWithImpl(v, t, t2));
}

abstract class BoothConfigurationModelCopyWith<
    $R,
    $In extends BoothConfigurationModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? boothName});
  BoothConfigurationModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _BoothConfigurationModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, BoothConfigurationModel, $Out>
    implements
        BoothConfigurationModelCopyWith<$R, BoothConfigurationModel, $Out> {
  _BoothConfigurationModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<BoothConfigurationModel> $mapper =
      BoothConfigurationModelMapper.ensureInitialized();
  @override
  $R call({String? boothName}) =>
      $apply(FieldCopyWithData({if (boothName != null) #boothName: boothName}));
  @override
  BoothConfigurationModel $make(CopyWithData data) => BoothConfigurationModel(
      boothName: data.get(#boothName, or: $value.boothName));

  @override
  BoothConfigurationModelCopyWith<$R2, BoothConfigurationModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _BoothConfigurationModelCopyWithImpl($value, $cast, t);
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'addon_model.dart';

class AddonModelMapper extends ClassMapperBase<AddonModel> {
  AddonModelMapper._();

  static AddonModelMapper? _instance;
  static AddonModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AddonModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'AddonModel';

  static String _$addOnId(AddonModel v) => v.addOnId;
  static const Field<AddonModel, String> _f$addOnId =
      Field('addOnId', _$addOnId, key: 'add_on_id');
  static String _$addOnName(AddonModel v) => v.addOnName;
  static const Field<AddonModel, String> _f$addOnName =
      Field('addOnName', _$addOnName, key: 'add_on_name');
  static int _$price(AddonModel v) => v.price;
  static const Field<AddonModel, int> _f$price = Field('price', _$price);
  static String _$type(AddonModel v) => v.type;
  static const Field<AddonModel, String> _f$type = Field('type', _$type);

  @override
  final MappableFields<AddonModel> fields = const {
    #addOnId: _f$addOnId,
    #addOnName: _f$addOnName,
    #price: _f$price,
    #type: _f$type,
  };

  static AddonModel _instantiate(DecodingData data) {
    return AddonModel(
        addOnId: data.dec(_f$addOnId),
        addOnName: data.dec(_f$addOnName),
        price: data.dec(_f$price),
        type: data.dec(_f$type));
  }

  @override
  final Function instantiate = _instantiate;

  static AddonModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AddonModel>(map);
  }

  static AddonModel fromJson(String json) {
    return ensureInitialized().decodeJson<AddonModel>(json);
  }
}

mixin AddonModelMappable {
  String toJson() {
    return AddonModelMapper.ensureInitialized()
        .encodeJson<AddonModel>(this as AddonModel);
  }

  Map<String, dynamic> toMap() {
    return AddonModelMapper.ensureInitialized()
        .encodeMap<AddonModel>(this as AddonModel);
  }

  AddonModelCopyWith<AddonModel, AddonModel, AddonModel> get copyWith =>
      _AddonModelCopyWithImpl(this as AddonModel, $identity, $identity);
  @override
  String toString() {
    return AddonModelMapper.ensureInitialized()
        .stringifyValue(this as AddonModel);
  }

  @override
  bool operator ==(Object other) {
    return AddonModelMapper.ensureInitialized()
        .equalsValue(this as AddonModel, other);
  }

  @override
  int get hashCode {
    return AddonModelMapper.ensureInitialized().hashValue(this as AddonModel);
  }
}

extension AddonModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, AddonModel, $Out> {
  AddonModelCopyWith<$R, AddonModel, $Out> get $asAddonModel =>
      $base.as((v, t, t2) => _AddonModelCopyWithImpl(v, t, t2));
}

abstract class AddonModelCopyWith<$R, $In extends AddonModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? addOnId, String? addOnName, int? price, String? type});
  AddonModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _AddonModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AddonModel, $Out>
    implements AddonModelCopyWith<$R, AddonModel, $Out> {
  _AddonModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AddonModel> $mapper =
      AddonModelMapper.ensureInitialized();
  @override
  $R call({String? addOnId, String? addOnName, int? price, String? type}) =>
      $apply(FieldCopyWithData({
        if (addOnId != null) #addOnId: addOnId,
        if (addOnName != null) #addOnName: addOnName,
        if (price != null) #price: price,
        if (type != null) #type: type
      }));
  @override
  AddonModel $make(CopyWithData data) => AddonModel(
      addOnId: data.get(#addOnId, or: $value.addOnId),
      addOnName: data.get(#addOnName, or: $value.addOnName),
      price: data.get(#price, or: $value.price),
      type: data.get(#type, or: $value.type));

  @override
  AddonModelCopyWith<$R2, AddonModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _AddonModelCopyWithImpl($value, $cast, t);
}

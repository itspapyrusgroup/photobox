// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'customer_model.dart';

class CustomerModelMapper extends ClassMapperBase<CustomerModel> {
  CustomerModelMapper._();

  static CustomerModelMapper? _instance;
  static CustomerModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CustomerModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'CustomerModel';

  static String _$name(CustomerModel v) => v.name;
  static const Field<CustomerModel, String> _f$name = Field('name', _$name);
  static String _$email(CustomerModel v) => v.email;
  static const Field<CustomerModel, String> _f$email = Field('email', _$email);
  static String _$phoneNumber(CustomerModel v) => v.phoneNumber;
  static const Field<CustomerModel, String> _f$phoneNumber =
      Field('phoneNumber', _$phoneNumber, key: 'phone_number');
  static String _$instagram(CustomerModel v) => v.instagram;
  static const Field<CustomerModel, String> _f$instagram =
      Field('instagram', _$instagram);

  @override
  final MappableFields<CustomerModel> fields = const {
    #name: _f$name,
    #email: _f$email,
    #phoneNumber: _f$phoneNumber,
    #instagram: _f$instagram,
  };

  static CustomerModel _instantiate(DecodingData data) {
    return CustomerModel(
        name: data.dec(_f$name),
        email: data.dec(_f$email),
        phoneNumber: data.dec(_f$phoneNumber),
        instagram: data.dec(_f$instagram));
  }

  @override
  final Function instantiate = _instantiate;

  static CustomerModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CustomerModel>(map);
  }

  static CustomerModel fromJson(String json) {
    return ensureInitialized().decodeJson<CustomerModel>(json);
  }
}

mixin CustomerModelMappable {
  String toJson() {
    return CustomerModelMapper.ensureInitialized()
        .encodeJson<CustomerModel>(this as CustomerModel);
  }

  Map<String, dynamic> toMap() {
    return CustomerModelMapper.ensureInitialized()
        .encodeMap<CustomerModel>(this as CustomerModel);
  }

  CustomerModelCopyWith<CustomerModel, CustomerModel, CustomerModel>
      get copyWith => _CustomerModelCopyWithImpl(
          this as CustomerModel, $identity, $identity);
  @override
  String toString() {
    return CustomerModelMapper.ensureInitialized()
        .stringifyValue(this as CustomerModel);
  }

  @override
  bool operator ==(Object other) {
    return CustomerModelMapper.ensureInitialized()
        .equalsValue(this as CustomerModel, other);
  }

  @override
  int get hashCode {
    return CustomerModelMapper.ensureInitialized()
        .hashValue(this as CustomerModel);
  }
}

extension CustomerModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CustomerModel, $Out> {
  CustomerModelCopyWith<$R, CustomerModel, $Out> get $asCustomerModel =>
      $base.as((v, t, t2) => _CustomerModelCopyWithImpl(v, t, t2));
}

abstract class CustomerModelCopyWith<$R, $In extends CustomerModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? name, String? email, String? phoneNumber, String? instagram});
  CustomerModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _CustomerModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CustomerModel, $Out>
    implements CustomerModelCopyWith<$R, CustomerModel, $Out> {
  _CustomerModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CustomerModel> $mapper =
      CustomerModelMapper.ensureInitialized();
  @override
  $R call(
          {String? name,
          String? email,
          String? phoneNumber,
          String? instagram}) =>
      $apply(FieldCopyWithData({
        if (name != null) #name: name,
        if (email != null) #email: email,
        if (phoneNumber != null) #phoneNumber: phoneNumber,
        if (instagram != null) #instagram: instagram
      }));
  @override
  CustomerModel $make(CopyWithData data) => CustomerModel(
      name: data.get(#name, or: $value.name),
      email: data.get(#email, or: $value.email),
      phoneNumber: data.get(#phoneNumber, or: $value.phoneNumber),
      instagram: data.get(#instagram, or: $value.instagram));

  @override
  CustomerModelCopyWith<$R2, CustomerModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _CustomerModelCopyWithImpl($value, $cast, t);
}

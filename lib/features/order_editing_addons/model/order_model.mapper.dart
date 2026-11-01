// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order_model.dart';

class OrderModelMapper extends ClassMapperBase<OrderModel> {
  OrderModelMapper._();

  static OrderModelMapper? _instance;
  static OrderModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = OrderModelMapper._());
      CustomerModelMapper.ensureInitialized();
      OrderItemMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'OrderModel';

  static int _$branchId(OrderModel v) => v.branchId;
  static const Field<OrderModel, int> _f$branchId =
      Field('branchId', _$branchId, key: 'branch_id');
  static CustomerModel _$customer(OrderModel v) => v.customer;
  static const Field<OrderModel, CustomerModel> _f$customer =
      Field('customer', _$customer);
  static List<OrderItem> _$addOns(OrderModel v) => v.addOns;
  static const Field<OrderModel, List<OrderItem>> _f$addOns =
      Field('addOns', _$addOns, key: 'add_ons');
  static double _$taxRate(OrderModel v) => v.taxRate;
  static const Field<OrderModel, double> _f$taxRate =
      Field('taxRate', _$taxRate, key: 'tax_rate');

  @override
  final MappableFields<OrderModel> fields = const {
    #branchId: _f$branchId,
    #customer: _f$customer,
    #addOns: _f$addOns,
    #taxRate: _f$taxRate,
  };

  static OrderModel _instantiate(DecodingData data) {
    return OrderModel(
        branchId: data.dec(_f$branchId),
        customer: data.dec(_f$customer),
        addOns: data.dec(_f$addOns),
        taxRate: data.dec(_f$taxRate));
  }

  @override
  final Function instantiate = _instantiate;

  static OrderModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OrderModel>(map);
  }

  static OrderModel fromJson(String json) {
    return ensureInitialized().decodeJson<OrderModel>(json);
  }
}

mixin OrderModelMappable {
  String toJson() {
    return OrderModelMapper.ensureInitialized()
        .encodeJson<OrderModel>(this as OrderModel);
  }

  Map<String, dynamic> toMap() {
    return OrderModelMapper.ensureInitialized()
        .encodeMap<OrderModel>(this as OrderModel);
  }

  OrderModelCopyWith<OrderModel, OrderModel, OrderModel> get copyWith =>
      _OrderModelCopyWithImpl(this as OrderModel, $identity, $identity);
  @override
  String toString() {
    return OrderModelMapper.ensureInitialized()
        .stringifyValue(this as OrderModel);
  }

  @override
  bool operator ==(Object other) {
    return OrderModelMapper.ensureInitialized()
        .equalsValue(this as OrderModel, other);
  }

  @override
  int get hashCode {
    return OrderModelMapper.ensureInitialized().hashValue(this as OrderModel);
  }
}

extension OrderModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, OrderModel, $Out> {
  OrderModelCopyWith<$R, OrderModel, $Out> get $asOrderModel =>
      $base.as((v, t, t2) => _OrderModelCopyWithImpl(v, t, t2));
}

abstract class OrderModelCopyWith<$R, $In extends OrderModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  CustomerModelCopyWith<$R, CustomerModel, CustomerModel> get customer;
  ListCopyWith<$R, OrderItem, OrderItemCopyWith<$R, OrderItem, OrderItem>>
      get addOns;
  $R call(
      {int? branchId,
      CustomerModel? customer,
      List<OrderItem>? addOns,
      double? taxRate});
  OrderModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _OrderModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OrderModel, $Out>
    implements OrderModelCopyWith<$R, OrderModel, $Out> {
  _OrderModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OrderModel> $mapper =
      OrderModelMapper.ensureInitialized();
  @override
  CustomerModelCopyWith<$R, CustomerModel, CustomerModel> get customer =>
      $value.customer.copyWith.$chain((v) => call(customer: v));
  @override
  ListCopyWith<$R, OrderItem, OrderItemCopyWith<$R, OrderItem, OrderItem>>
      get addOns => ListCopyWith($value.addOns, (v, t) => v.copyWith.$chain(t),
          (v) => call(addOns: v));
  @override
  $R call(
          {int? branchId,
          CustomerModel? customer,
          List<OrderItem>? addOns,
          double? taxRate}) =>
      $apply(FieldCopyWithData({
        if (branchId != null) #branchId: branchId,
        if (customer != null) #customer: customer,
        if (addOns != null) #addOns: addOns,
        if (taxRate != null) #taxRate: taxRate
      }));
  @override
  OrderModel $make(CopyWithData data) => OrderModel(
      branchId: data.get(#branchId, or: $value.branchId),
      customer: data.get(#customer, or: $value.customer),
      addOns: data.get(#addOns, or: $value.addOns),
      taxRate: data.get(#taxRate, or: $value.taxRate));

  @override
  OrderModelCopyWith<$R2, OrderModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _OrderModelCopyWithImpl($value, $cast, t);
}

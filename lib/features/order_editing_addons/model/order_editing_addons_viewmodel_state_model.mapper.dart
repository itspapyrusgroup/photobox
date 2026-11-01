// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order_editing_addons_viewmodel_state_model.dart';

class OrderEditingAddonsViewmodelStateModelMapper
    extends ClassMapperBase<OrderEditingAddonsViewmodelStateModel> {
  OrderEditingAddonsViewmodelStateModelMapper._();

  static OrderEditingAddonsViewmodelStateModelMapper? _instance;
  static OrderEditingAddonsViewmodelStateModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = OrderEditingAddonsViewmodelStateModelMapper._());
      OrderModelMapper.ensureInitialized();
      OrderPaymentInvoiceModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'OrderEditingAddonsViewmodelStateModel';

  static OrderModel _$order(OrderEditingAddonsViewmodelStateModel v) => v.order;
  static const Field<OrderEditingAddonsViewmodelStateModel, OrderModel>
      _f$order = Field('order', _$order);
  static OrderPaymentInvoiceModel? _$orderPaymentInvoice(
          OrderEditingAddonsViewmodelStateModel v) =>
      v.orderPaymentInvoice;
  static const Field<OrderEditingAddonsViewmodelStateModel,
          OrderPaymentInvoiceModel> _f$orderPaymentInvoice =
      Field('orderPaymentInvoice', _$orderPaymentInvoice,
          key: 'order_payment_invoice', opt: true);

  @override
  final MappableFields<OrderEditingAddonsViewmodelStateModel> fields = const {
    #order: _f$order,
    #orderPaymentInvoice: _f$orderPaymentInvoice,
  };

  static OrderEditingAddonsViewmodelStateModel _instantiate(DecodingData data) {
    return OrderEditingAddonsViewmodelStateModel(
        order: data.dec(_f$order),
        orderPaymentInvoice: data.dec(_f$orderPaymentInvoice));
  }

  @override
  final Function instantiate = _instantiate;

  static OrderEditingAddonsViewmodelStateModel fromMap(
      Map<String, dynamic> map) {
    return ensureInitialized()
        .decodeMap<OrderEditingAddonsViewmodelStateModel>(map);
  }

  static OrderEditingAddonsViewmodelStateModel fromJson(String json) {
    return ensureInitialized()
        .decodeJson<OrderEditingAddonsViewmodelStateModel>(json);
  }
}

mixin OrderEditingAddonsViewmodelStateModelMappable {
  String toJson() {
    return OrderEditingAddonsViewmodelStateModelMapper.ensureInitialized()
        .encodeJson<OrderEditingAddonsViewmodelStateModel>(
            this as OrderEditingAddonsViewmodelStateModel);
  }

  Map<String, dynamic> toMap() {
    return OrderEditingAddonsViewmodelStateModelMapper.ensureInitialized()
        .encodeMap<OrderEditingAddonsViewmodelStateModel>(
            this as OrderEditingAddonsViewmodelStateModel);
  }

  OrderEditingAddonsViewmodelStateModelCopyWith<
          OrderEditingAddonsViewmodelStateModel,
          OrderEditingAddonsViewmodelStateModel,
          OrderEditingAddonsViewmodelStateModel>
      get copyWith => _OrderEditingAddonsViewmodelStateModelCopyWithImpl(
          this as OrderEditingAddonsViewmodelStateModel, $identity, $identity);
  @override
  String toString() {
    return OrderEditingAddonsViewmodelStateModelMapper.ensureInitialized()
        .stringifyValue(this as OrderEditingAddonsViewmodelStateModel);
  }

  @override
  bool operator ==(Object other) {
    return OrderEditingAddonsViewmodelStateModelMapper.ensureInitialized()
        .equalsValue(this as OrderEditingAddonsViewmodelStateModel, other);
  }

  @override
  int get hashCode {
    return OrderEditingAddonsViewmodelStateModelMapper.ensureInitialized()
        .hashValue(this as OrderEditingAddonsViewmodelStateModel);
  }
}

extension OrderEditingAddonsViewmodelStateModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, OrderEditingAddonsViewmodelStateModel, $Out> {
  OrderEditingAddonsViewmodelStateModelCopyWith<$R,
          OrderEditingAddonsViewmodelStateModel, $Out>
      get $asOrderEditingAddonsViewmodelStateModel => $base.as((v, t, t2) =>
          _OrderEditingAddonsViewmodelStateModelCopyWithImpl(v, t, t2));
}

abstract class OrderEditingAddonsViewmodelStateModelCopyWith<
    $R,
    $In extends OrderEditingAddonsViewmodelStateModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  OrderModelCopyWith<$R, OrderModel, OrderModel> get order;
  OrderPaymentInvoiceModelCopyWith<$R, OrderPaymentInvoiceModel,
      OrderPaymentInvoiceModel>? get orderPaymentInvoice;
  $R call({OrderModel? order, OrderPaymentInvoiceModel? orderPaymentInvoice});
  OrderEditingAddonsViewmodelStateModelCopyWith<$R2, $In, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _OrderEditingAddonsViewmodelStateModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OrderEditingAddonsViewmodelStateModel, $Out>
    implements
        OrderEditingAddonsViewmodelStateModelCopyWith<$R,
            OrderEditingAddonsViewmodelStateModel, $Out> {
  _OrderEditingAddonsViewmodelStateModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OrderEditingAddonsViewmodelStateModel> $mapper =
      OrderEditingAddonsViewmodelStateModelMapper.ensureInitialized();
  @override
  OrderModelCopyWith<$R, OrderModel, OrderModel> get order =>
      $value.order.copyWith.$chain((v) => call(order: v));
  @override
  OrderPaymentInvoiceModelCopyWith<$R, OrderPaymentInvoiceModel,
          OrderPaymentInvoiceModel>?
      get orderPaymentInvoice => $value.orderPaymentInvoice?.copyWith
          .$chain((v) => call(orderPaymentInvoice: v));
  @override
  $R call({OrderModel? order, Object? orderPaymentInvoice = $none}) =>
      $apply(FieldCopyWithData({
        if (order != null) #order: order,
        if (orderPaymentInvoice != $none)
          #orderPaymentInvoice: orderPaymentInvoice
      }));
  @override
  OrderEditingAddonsViewmodelStateModel $make(CopyWithData data) =>
      OrderEditingAddonsViewmodelStateModel(
          order: data.get(#order, or: $value.order),
          orderPaymentInvoice:
              data.get(#orderPaymentInvoice, or: $value.orderPaymentInvoice));

  @override
  OrderEditingAddonsViewmodelStateModelCopyWith<$R2,
      OrderEditingAddonsViewmodelStateModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _OrderEditingAddonsViewmodelStateModelCopyWithImpl($value, $cast, t);
}

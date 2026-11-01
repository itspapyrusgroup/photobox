// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order_viewmodel_state_model.dart';

class OrderViewmodelStateModelMapper
    extends ClassMapperBase<OrderViewmodelStateModel> {
  OrderViewmodelStateModelMapper._();

  static OrderViewmodelStateModelMapper? _instance;
  static OrderViewmodelStateModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = OrderViewmodelStateModelMapper._());
      OrderModelMapper.ensureInitialized();
      OrderPaymentInvoiceModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'OrderViewmodelStateModel';

  static int _$activeServiceId(OrderViewmodelStateModel v) => v.activeServiceId;
  static const Field<OrderViewmodelStateModel, int> _f$activeServiceId =
      Field('activeServiceId', _$activeServiceId, key: 'active_service_id');
  static OrderViewmodelStateModelUi _$ui(OrderViewmodelStateModel v) => v.ui;
  static const Field<OrderViewmodelStateModel, OrderViewmodelStateModelUi>
      _f$ui =
      Field('ui', _$ui, opt: true, def: OrderViewmodelStateModelUi.form);
  static OrderModel _$order(OrderViewmodelStateModel v) => v.order;
  static const Field<OrderViewmodelStateModel, OrderModel> _f$order =
      Field('order', _$order);
  static OrderPaymentInvoiceModel? _$orderPaymentInvoice(
          OrderViewmodelStateModel v) =>
      v.orderPaymentInvoice;
  static const Field<OrderViewmodelStateModel, OrderPaymentInvoiceModel>
      _f$orderPaymentInvoice = Field(
          'orderPaymentInvoice', _$orderPaymentInvoice,
          key: 'order_payment_invoice', opt: true);

  @override
  final MappableFields<OrderViewmodelStateModel> fields = const {
    #activeServiceId: _f$activeServiceId,
    #ui: _f$ui,
    #order: _f$order,
    #orderPaymentInvoice: _f$orderPaymentInvoice,
  };

  static OrderViewmodelStateModel _instantiate(DecodingData data) {
    return OrderViewmodelStateModel(
        activeServiceId: data.dec(_f$activeServiceId),
        ui: data.dec(_f$ui),
        order: data.dec(_f$order),
        orderPaymentInvoice: data.dec(_f$orderPaymentInvoice));
  }

  @override
  final Function instantiate = _instantiate;

  static OrderViewmodelStateModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OrderViewmodelStateModel>(map);
  }

  static OrderViewmodelStateModel fromJson(String json) {
    return ensureInitialized().decodeJson<OrderViewmodelStateModel>(json);
  }
}

mixin OrderViewmodelStateModelMappable {
  String toJson() {
    return OrderViewmodelStateModelMapper.ensureInitialized()
        .encodeJson<OrderViewmodelStateModel>(this as OrderViewmodelStateModel);
  }

  Map<String, dynamic> toMap() {
    return OrderViewmodelStateModelMapper.ensureInitialized()
        .encodeMap<OrderViewmodelStateModel>(this as OrderViewmodelStateModel);
  }

  OrderViewmodelStateModelCopyWith<OrderViewmodelStateModel,
          OrderViewmodelStateModel, OrderViewmodelStateModel>
      get copyWith => _OrderViewmodelStateModelCopyWithImpl(
          this as OrderViewmodelStateModel, $identity, $identity);
  @override
  String toString() {
    return OrderViewmodelStateModelMapper.ensureInitialized()
        .stringifyValue(this as OrderViewmodelStateModel);
  }

  @override
  bool operator ==(Object other) {
    return OrderViewmodelStateModelMapper.ensureInitialized()
        .equalsValue(this as OrderViewmodelStateModel, other);
  }

  @override
  int get hashCode {
    return OrderViewmodelStateModelMapper.ensureInitialized()
        .hashValue(this as OrderViewmodelStateModel);
  }
}

extension OrderViewmodelStateModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, OrderViewmodelStateModel, $Out> {
  OrderViewmodelStateModelCopyWith<$R, OrderViewmodelStateModel, $Out>
      get $asOrderViewmodelStateModel => $base
          .as((v, t, t2) => _OrderViewmodelStateModelCopyWithImpl(v, t, t2));
}

abstract class OrderViewmodelStateModelCopyWith<
    $R,
    $In extends OrderViewmodelStateModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  OrderModelCopyWith<$R, OrderModel, OrderModel> get order;
  OrderPaymentInvoiceModelCopyWith<$R, OrderPaymentInvoiceModel,
      OrderPaymentInvoiceModel>? get orderPaymentInvoice;
  $R call(
      {int? activeServiceId,
      OrderViewmodelStateModelUi? ui,
      OrderModel? order,
      OrderPaymentInvoiceModel? orderPaymentInvoice});
  OrderViewmodelStateModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _OrderViewmodelStateModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OrderViewmodelStateModel, $Out>
    implements
        OrderViewmodelStateModelCopyWith<$R, OrderViewmodelStateModel, $Out> {
  _OrderViewmodelStateModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OrderViewmodelStateModel> $mapper =
      OrderViewmodelStateModelMapper.ensureInitialized();
  @override
  OrderModelCopyWith<$R, OrderModel, OrderModel> get order =>
      $value.order.copyWith.$chain((v) => call(order: v));
  @override
  OrderPaymentInvoiceModelCopyWith<$R, OrderPaymentInvoiceModel,
          OrderPaymentInvoiceModel>?
      get orderPaymentInvoice => $value.orderPaymentInvoice?.copyWith
          .$chain((v) => call(orderPaymentInvoice: v));
  @override
  $R call(
          {int? activeServiceId,
          OrderViewmodelStateModelUi? ui,
          OrderModel? order,
          Object? orderPaymentInvoice = $none}) =>
      $apply(FieldCopyWithData({
        if (activeServiceId != null) #activeServiceId: activeServiceId,
        if (ui != null) #ui: ui,
        if (order != null) #order: order,
        if (orderPaymentInvoice != $none)
          #orderPaymentInvoice: orderPaymentInvoice
      }));
  @override
  OrderViewmodelStateModel $make(CopyWithData data) => OrderViewmodelStateModel(
      activeServiceId: data.get(#activeServiceId, or: $value.activeServiceId),
      ui: data.get(#ui, or: $value.ui),
      order: data.get(#order, or: $value.order),
      orderPaymentInvoice:
          data.get(#orderPaymentInvoice, or: $value.orderPaymentInvoice));

  @override
  OrderViewmodelStateModelCopyWith<$R2, OrderViewmodelStateModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _OrderViewmodelStateModelCopyWithImpl($value, $cast, t);
}

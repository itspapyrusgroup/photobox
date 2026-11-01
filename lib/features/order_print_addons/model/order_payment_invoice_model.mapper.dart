// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order_payment_invoice_model.dart';

class OrderPaymentInvoiceModelMapper
    extends ClassMapperBase<OrderPaymentInvoiceModel> {
  OrderPaymentInvoiceModelMapper._();

  static OrderPaymentInvoiceModelMapper? _instance;
  static OrderPaymentInvoiceModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = OrderPaymentInvoiceModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'OrderPaymentInvoiceModel';

  static String _$referenceId(OrderPaymentInvoiceModel v) => v.referenceId;
  static const Field<OrderPaymentInvoiceModel, String> _f$referenceId =
      Field('referenceId', _$referenceId, key: 'reference_id');
  static String? _$paymentStatus(OrderPaymentInvoiceModel v) => v.paymentStatus;
  static const Field<OrderPaymentInvoiceModel, String> _f$paymentStatus =
      Field('paymentStatus', _$paymentStatus, key: 'payment_status', opt: true);
  static String? _$id(OrderPaymentInvoiceModel v) => v.id;
  static const Field<OrderPaymentInvoiceModel, String> _f$id =
      Field('id', _$id, opt: true);
  static String? _$qrString(OrderPaymentInvoiceModel v) => v.qrString;
  static const Field<OrderPaymentInvoiceModel, String> _f$qrString =
      Field('qrString', _$qrString, key: 'qr_string', opt: true);

  @override
  final MappableFields<OrderPaymentInvoiceModel> fields = const {
    #referenceId: _f$referenceId,
    #paymentStatus: _f$paymentStatus,
    #id: _f$id,
    #qrString: _f$qrString,
  };

  static OrderPaymentInvoiceModel _instantiate(DecodingData data) {
    return OrderPaymentInvoiceModel(
        referenceId: data.dec(_f$referenceId),
        paymentStatus: data.dec(_f$paymentStatus),
        id: data.dec(_f$id),
        qrString: data.dec(_f$qrString));
  }

  @override
  final Function instantiate = _instantiate;

  static OrderPaymentInvoiceModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OrderPaymentInvoiceModel>(map);
  }

  static OrderPaymentInvoiceModel fromJson(String json) {
    return ensureInitialized().decodeJson<OrderPaymentInvoiceModel>(json);
  }
}

mixin OrderPaymentInvoiceModelMappable {
  String toJson() {
    return OrderPaymentInvoiceModelMapper.ensureInitialized()
        .encodeJson<OrderPaymentInvoiceModel>(this as OrderPaymentInvoiceModel);
  }

  Map<String, dynamic> toMap() {
    return OrderPaymentInvoiceModelMapper.ensureInitialized()
        .encodeMap<OrderPaymentInvoiceModel>(this as OrderPaymentInvoiceModel);
  }

  OrderPaymentInvoiceModelCopyWith<OrderPaymentInvoiceModel,
          OrderPaymentInvoiceModel, OrderPaymentInvoiceModel>
      get copyWith => _OrderPaymentInvoiceModelCopyWithImpl(
          this as OrderPaymentInvoiceModel, $identity, $identity);
  @override
  String toString() {
    return OrderPaymentInvoiceModelMapper.ensureInitialized()
        .stringifyValue(this as OrderPaymentInvoiceModel);
  }

  @override
  bool operator ==(Object other) {
    return OrderPaymentInvoiceModelMapper.ensureInitialized()
        .equalsValue(this as OrderPaymentInvoiceModel, other);
  }

  @override
  int get hashCode {
    return OrderPaymentInvoiceModelMapper.ensureInitialized()
        .hashValue(this as OrderPaymentInvoiceModel);
  }
}

extension OrderPaymentInvoiceModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, OrderPaymentInvoiceModel, $Out> {
  OrderPaymentInvoiceModelCopyWith<$R, OrderPaymentInvoiceModel, $Out>
      get $asOrderPaymentInvoiceModel => $base
          .as((v, t, t2) => _OrderPaymentInvoiceModelCopyWithImpl(v, t, t2));
}

abstract class OrderPaymentInvoiceModelCopyWith<
    $R,
    $In extends OrderPaymentInvoiceModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? referenceId,
      String? paymentStatus,
      String? id,
      String? qrString});
  OrderPaymentInvoiceModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _OrderPaymentInvoiceModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OrderPaymentInvoiceModel, $Out>
    implements
        OrderPaymentInvoiceModelCopyWith<$R, OrderPaymentInvoiceModel, $Out> {
  _OrderPaymentInvoiceModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OrderPaymentInvoiceModel> $mapper =
      OrderPaymentInvoiceModelMapper.ensureInitialized();
  @override
  $R call(
          {String? referenceId,
          Object? paymentStatus = $none,
          Object? id = $none,
          Object? qrString = $none}) =>
      $apply(FieldCopyWithData({
        if (referenceId != null) #referenceId: referenceId,
        if (paymentStatus != $none) #paymentStatus: paymentStatus,
        if (id != $none) #id: id,
        if (qrString != $none) #qrString: qrString
      }));
  @override
  OrderPaymentInvoiceModel $make(CopyWithData data) => OrderPaymentInvoiceModel(
      referenceId: data.get(#referenceId, or: $value.referenceId),
      paymentStatus: data.get(#paymentStatus, or: $value.paymentStatus),
      id: data.get(#id, or: $value.id),
      qrString: data.get(#qrString, or: $value.qrString));

  @override
  OrderPaymentInvoiceModelCopyWith<$R2, OrderPaymentInvoiceModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _OrderPaymentInvoiceModelCopyWithImpl($value, $cast, t);
}

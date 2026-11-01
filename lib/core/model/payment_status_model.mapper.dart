// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'payment_status_model.dart';

class PaymentStatusMapper extends EnumMapper<PaymentStatus> {
  PaymentStatusMapper._();

  static PaymentStatusMapper? _instance;
  static PaymentStatusMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PaymentStatusMapper._());
    }
    return _instance!;
  }

  static PaymentStatus fromValue(dynamic value) {
    ensureInitialized();
    return MapperContainer.globals.fromValue(value);
  }

  @override
  PaymentStatus decode(dynamic value) {
    switch (value) {
      case 'PENDING':
        return PaymentStatus.pending;
      case 'PAID':
        return PaymentStatus.paid;
      case 'FAILED':
        return PaymentStatus.failed;
      default:
        throw MapperException.unknownEnumValue(value);
    }
  }

  @override
  dynamic encode(PaymentStatus self) {
    switch (self) {
      case PaymentStatus.pending:
        return 'PENDING';
      case PaymentStatus.paid:
        return 'PAID';
      case PaymentStatus.failed:
        return 'FAILED';
    }
  }
}

extension PaymentStatusMapperExtension on PaymentStatus {
  String toValue() {
    PaymentStatusMapper.ensureInitialized();
    return MapperContainer.globals.toValue<PaymentStatus>(this) as String;
  }
}

class PaymentStatusModelMapper extends ClassMapperBase<PaymentStatusModel> {
  PaymentStatusModelMapper._();

  static PaymentStatusModelMapper? _instance;
  static PaymentStatusModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PaymentStatusModelMapper._());
      PaymentStatusMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PaymentStatusModel';

  static PaymentStatus _$paymentStatus(PaymentStatusModel v) => v.paymentStatus;
  static const Field<PaymentStatusModel, PaymentStatus> _f$paymentStatus =
      Field('paymentStatus', _$paymentStatus, key: 'payment_status');
  static String _$transactionCode(PaymentStatusModel v) => v.transactionCode;
  static const Field<PaymentStatusModel, String> _f$transactionCode =
      Field('transactionCode', _$transactionCode, key: 'transaction_code');

  @override
  final MappableFields<PaymentStatusModel> fields = const {
    #paymentStatus: _f$paymentStatus,
    #transactionCode: _f$transactionCode,
  };

  static PaymentStatusModel _instantiate(DecodingData data) {
    return PaymentStatusModel(
        paymentStatus: data.dec(_f$paymentStatus),
        transactionCode: data.dec(_f$transactionCode));
  }

  @override
  final Function instantiate = _instantiate;

  static PaymentStatusModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PaymentStatusModel>(map);
  }

  static PaymentStatusModel fromJson(String json) {
    return ensureInitialized().decodeJson<PaymentStatusModel>(json);
  }
}

mixin PaymentStatusModelMappable {
  String toJson() {
    return PaymentStatusModelMapper.ensureInitialized()
        .encodeJson<PaymentStatusModel>(this as PaymentStatusModel);
  }

  Map<String, dynamic> toMap() {
    return PaymentStatusModelMapper.ensureInitialized()
        .encodeMap<PaymentStatusModel>(this as PaymentStatusModel);
  }

  PaymentStatusModelCopyWith<PaymentStatusModel, PaymentStatusModel,
          PaymentStatusModel>
      get copyWith => _PaymentStatusModelCopyWithImpl(
          this as PaymentStatusModel, $identity, $identity);
  @override
  String toString() {
    return PaymentStatusModelMapper.ensureInitialized()
        .stringifyValue(this as PaymentStatusModel);
  }

  @override
  bool operator ==(Object other) {
    return PaymentStatusModelMapper.ensureInitialized()
        .equalsValue(this as PaymentStatusModel, other);
  }

  @override
  int get hashCode {
    return PaymentStatusModelMapper.ensureInitialized()
        .hashValue(this as PaymentStatusModel);
  }
}

extension PaymentStatusModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PaymentStatusModel, $Out> {
  PaymentStatusModelCopyWith<$R, PaymentStatusModel, $Out>
      get $asPaymentStatusModel =>
          $base.as((v, t, t2) => _PaymentStatusModelCopyWithImpl(v, t, t2));
}

abstract class PaymentStatusModelCopyWith<$R, $In extends PaymentStatusModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call({PaymentStatus? paymentStatus, String? transactionCode});
  PaymentStatusModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PaymentStatusModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PaymentStatusModel, $Out>
    implements PaymentStatusModelCopyWith<$R, PaymentStatusModel, $Out> {
  _PaymentStatusModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PaymentStatusModel> $mapper =
      PaymentStatusModelMapper.ensureInitialized();
  @override
  $R call({PaymentStatus? paymentStatus, String? transactionCode}) =>
      $apply(FieldCopyWithData({
        if (paymentStatus != null) #paymentStatus: paymentStatus,
        if (transactionCode != null) #transactionCode: transactionCode
      }));
  @override
  PaymentStatusModel $make(CopyWithData data) => PaymentStatusModel(
      paymentStatus: data.get(#paymentStatus, or: $value.paymentStatus),
      transactionCode: data.get(#transactionCode, or: $value.transactionCode));

  @override
  PaymentStatusModelCopyWith<$R2, PaymentStatusModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PaymentStatusModelCopyWithImpl($value, $cast, t);
}

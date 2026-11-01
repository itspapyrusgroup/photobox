// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'payment_methods_model.dart';

class PaymentMethodsModelMapper extends ClassMapperBase<PaymentMethodsModel> {
  PaymentMethodsModelMapper._();

  static PaymentMethodsModelMapper? _instance;
  static PaymentMethodsModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PaymentMethodsModelMapper._());
      PaymentMethodModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PaymentMethodsModel';

  static List<PaymentMethodModel>? _$bankTransfer(PaymentMethodsModel v) =>
      v.bankTransfer;
  static const Field<PaymentMethodsModel, List<PaymentMethodModel>>
      _f$bankTransfer =
      Field('bankTransfer', _$bankTransfer, key: 'bank_transfer', opt: true);
  static List<PaymentMethodModel>? _$retailOutlet(PaymentMethodsModel v) =>
      v.retailOutlet;
  static const Field<PaymentMethodsModel, List<PaymentMethodModel>>
      _f$retailOutlet =
      Field('retailOutlet', _$retailOutlet, key: 'retail_outlet', opt: true);
  static List<PaymentMethodModel>? _$ewallet(PaymentMethodsModel v) =>
      v.ewallet;
  static const Field<PaymentMethodsModel, List<PaymentMethodModel>> _f$ewallet =
      Field('ewallet', _$ewallet, opt: true);
  static List<PaymentMethodModel>? _$qris(PaymentMethodsModel v) => v.qris;
  static const Field<PaymentMethodsModel, List<PaymentMethodModel>> _f$qris =
      Field('qris', _$qris, opt: true);
  static List<PaymentMethodModel>? _$directDebit(PaymentMethodsModel v) =>
      v.directDebit;
  static const Field<PaymentMethodsModel, List<PaymentMethodModel>>
      _f$directDebit =
      Field('directDebit', _$directDebit, key: 'direct_debit', opt: true);
  static List<PaymentMethodModel>? _$paylater(PaymentMethodsModel v) =>
      v.paylater;
  static const Field<PaymentMethodsModel, List<PaymentMethodModel>>
      _f$paylater = Field('paylater', _$paylater, opt: true);
  static List<PaymentMethodModel>? _$creditCard(PaymentMethodsModel v) =>
      v.creditCard;
  static const Field<PaymentMethodsModel, List<PaymentMethodModel>>
      _f$creditCard =
      Field('creditCard', _$creditCard, key: 'credit_card', opt: true);
  static PaymentMethodModel? _$offline(PaymentMethodsModel v) => v.offline;
  static const Field<PaymentMethodsModel, PaymentMethodModel> _f$offline =
      Field('offline', _$offline, opt: true);

  @override
  final MappableFields<PaymentMethodsModel> fields = const {
    #bankTransfer: _f$bankTransfer,
    #retailOutlet: _f$retailOutlet,
    #ewallet: _f$ewallet,
    #qris: _f$qris,
    #directDebit: _f$directDebit,
    #paylater: _f$paylater,
    #creditCard: _f$creditCard,
    #offline: _f$offline,
  };

  static PaymentMethodsModel _instantiate(DecodingData data) {
    return PaymentMethodsModel(
        bankTransfer: data.dec(_f$bankTransfer),
        retailOutlet: data.dec(_f$retailOutlet),
        ewallet: data.dec(_f$ewallet),
        qris: data.dec(_f$qris),
        directDebit: data.dec(_f$directDebit),
        paylater: data.dec(_f$paylater),
        creditCard: data.dec(_f$creditCard),
        offline: data.dec(_f$offline));
  }

  @override
  final Function instantiate = _instantiate;

  static PaymentMethodsModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PaymentMethodsModel>(map);
  }

  static PaymentMethodsModel fromJson(String json) {
    return ensureInitialized().decodeJson<PaymentMethodsModel>(json);
  }
}

mixin PaymentMethodsModelMappable {
  String toJson() {
    return PaymentMethodsModelMapper.ensureInitialized()
        .encodeJson<PaymentMethodsModel>(this as PaymentMethodsModel);
  }

  Map<String, dynamic> toMap() {
    return PaymentMethodsModelMapper.ensureInitialized()
        .encodeMap<PaymentMethodsModel>(this as PaymentMethodsModel);
  }

  PaymentMethodsModelCopyWith<PaymentMethodsModel, PaymentMethodsModel,
          PaymentMethodsModel>
      get copyWith => _PaymentMethodsModelCopyWithImpl(
          this as PaymentMethodsModel, $identity, $identity);
  @override
  String toString() {
    return PaymentMethodsModelMapper.ensureInitialized()
        .stringifyValue(this as PaymentMethodsModel);
  }

  @override
  bool operator ==(Object other) {
    return PaymentMethodsModelMapper.ensureInitialized()
        .equalsValue(this as PaymentMethodsModel, other);
  }

  @override
  int get hashCode {
    return PaymentMethodsModelMapper.ensureInitialized()
        .hashValue(this as PaymentMethodsModel);
  }
}

extension PaymentMethodsModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PaymentMethodsModel, $Out> {
  PaymentMethodsModelCopyWith<$R, PaymentMethodsModel, $Out>
      get $asPaymentMethodsModel =>
          $base.as((v, t, t2) => _PaymentMethodsModelCopyWithImpl(v, t, t2));
}

abstract class PaymentMethodsModelCopyWith<$R, $In extends PaymentMethodsModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get bankTransfer;
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get retailOutlet;
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get ewallet;
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get qris;
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get directDebit;
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get paylater;
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get creditCard;
  PaymentMethodModelCopyWith<$R, PaymentMethodModel, PaymentMethodModel>?
      get offline;
  $R call(
      {List<PaymentMethodModel>? bankTransfer,
      List<PaymentMethodModel>? retailOutlet,
      List<PaymentMethodModel>? ewallet,
      List<PaymentMethodModel>? qris,
      List<PaymentMethodModel>? directDebit,
      List<PaymentMethodModel>? paylater,
      List<PaymentMethodModel>? creditCard,
      PaymentMethodModel? offline});
  PaymentMethodsModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PaymentMethodsModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PaymentMethodsModel, $Out>
    implements PaymentMethodsModelCopyWith<$R, PaymentMethodsModel, $Out> {
  _PaymentMethodsModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PaymentMethodsModel> $mapper =
      PaymentMethodsModelMapper.ensureInitialized();
  @override
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get bankTransfer => $value.bankTransfer != null
      ? ListCopyWith($value.bankTransfer!, (v, t) => v.copyWith.$chain(t),
          (v) => call(bankTransfer: v))
      : null;
  @override
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get retailOutlet => $value.retailOutlet != null
      ? ListCopyWith($value.retailOutlet!, (v, t) => v.copyWith.$chain(t),
          (v) => call(retailOutlet: v))
      : null;
  @override
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get ewallet => $value.ewallet != null
      ? ListCopyWith($value.ewallet!, (v, t) => v.copyWith.$chain(t),
          (v) => call(ewallet: v))
      : null;
  @override
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get qris => $value.qris != null
      ? ListCopyWith(
          $value.qris!, (v, t) => v.copyWith.$chain(t), (v) => call(qris: v))
      : null;
  @override
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get directDebit => $value.directDebit != null
      ? ListCopyWith($value.directDebit!, (v, t) => v.copyWith.$chain(t),
          (v) => call(directDebit: v))
      : null;
  @override
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get paylater => $value.paylater != null
      ? ListCopyWith($value.paylater!, (v, t) => v.copyWith.$chain(t),
          (v) => call(paylater: v))
      : null;
  @override
  ListCopyWith<
      $R,
      PaymentMethodModel,
      PaymentMethodModelCopyWith<$R, PaymentMethodModel,
          PaymentMethodModel>>? get creditCard => $value.creditCard != null
      ? ListCopyWith($value.creditCard!, (v, t) => v.copyWith.$chain(t),
          (v) => call(creditCard: v))
      : null;
  @override
  PaymentMethodModelCopyWith<$R, PaymentMethodModel, PaymentMethodModel>?
      get offline => $value.offline?.copyWith.$chain((v) => call(offline: v));
  @override
  $R call(
          {Object? bankTransfer = $none,
          Object? retailOutlet = $none,
          Object? ewallet = $none,
          Object? qris = $none,
          Object? directDebit = $none,
          Object? paylater = $none,
          Object? creditCard = $none,
          Object? offline = $none}) =>
      $apply(FieldCopyWithData({
        if (bankTransfer != $none) #bankTransfer: bankTransfer,
        if (retailOutlet != $none) #retailOutlet: retailOutlet,
        if (ewallet != $none) #ewallet: ewallet,
        if (qris != $none) #qris: qris,
        if (directDebit != $none) #directDebit: directDebit,
        if (paylater != $none) #paylater: paylater,
        if (creditCard != $none) #creditCard: creditCard,
        if (offline != $none) #offline: offline
      }));
  @override
  PaymentMethodsModel $make(CopyWithData data) => PaymentMethodsModel(
      bankTransfer: data.get(#bankTransfer, or: $value.bankTransfer),
      retailOutlet: data.get(#retailOutlet, or: $value.retailOutlet),
      ewallet: data.get(#ewallet, or: $value.ewallet),
      qris: data.get(#qris, or: $value.qris),
      directDebit: data.get(#directDebit, or: $value.directDebit),
      paylater: data.get(#paylater, or: $value.paylater),
      creditCard: data.get(#creditCard, or: $value.creditCard),
      offline: data.get(#offline, or: $value.offline));

  @override
  PaymentMethodsModelCopyWith<$R2, PaymentMethodsModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _PaymentMethodsModelCopyWithImpl($value, $cast, t);
}

class PaymentMethodModelMapper extends ClassMapperBase<PaymentMethodModel> {
  PaymentMethodModelMapper._();

  static PaymentMethodModelMapper? _instance;
  static PaymentMethodModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PaymentMethodModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'PaymentMethodModel';

  static int _$branchId(PaymentMethodModel v) => v.branchId;
  static const Field<PaymentMethodModel, int> _f$branchId =
      Field('branchId', _$branchId, key: 'branch_id');
  static String _$channelCode(PaymentMethodModel v) => v.channelCode;
  static const Field<PaymentMethodModel, String> _f$channelCode =
      Field('channelCode', _$channelCode, key: 'channel_code');
  static String? _$image(PaymentMethodModel v) => v.image;
  static const Field<PaymentMethodModel, String> _f$image =
      Field('image', _$image, opt: true);
  static String _$paymentChannel(PaymentMethodModel v) => v.paymentChannel;
  static const Field<PaymentMethodModel, String> _f$paymentChannel =
      Field('paymentChannel', _$paymentChannel, key: 'payment_channel');
  static String _$paymentMethodId(PaymentMethodModel v) => v.paymentMethodId;
  static const Field<PaymentMethodModel, String> _f$paymentMethodId =
      Field('paymentMethodId', _$paymentMethodId, key: 'payment_method_id');

  @override
  final MappableFields<PaymentMethodModel> fields = const {
    #branchId: _f$branchId,
    #channelCode: _f$channelCode,
    #image: _f$image,
    #paymentChannel: _f$paymentChannel,
    #paymentMethodId: _f$paymentMethodId,
  };

  static PaymentMethodModel _instantiate(DecodingData data) {
    return PaymentMethodModel(
        branchId: data.dec(_f$branchId),
        channelCode: data.dec(_f$channelCode),
        image: data.dec(_f$image),
        paymentChannel: data.dec(_f$paymentChannel),
        paymentMethodId: data.dec(_f$paymentMethodId));
  }

  @override
  final Function instantiate = _instantiate;

  static PaymentMethodModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PaymentMethodModel>(map);
  }

  static PaymentMethodModel fromJson(String json) {
    return ensureInitialized().decodeJson<PaymentMethodModel>(json);
  }
}

mixin PaymentMethodModelMappable {
  String toJson() {
    return PaymentMethodModelMapper.ensureInitialized()
        .encodeJson<PaymentMethodModel>(this as PaymentMethodModel);
  }

  Map<String, dynamic> toMap() {
    return PaymentMethodModelMapper.ensureInitialized()
        .encodeMap<PaymentMethodModel>(this as PaymentMethodModel);
  }

  PaymentMethodModelCopyWith<PaymentMethodModel, PaymentMethodModel,
          PaymentMethodModel>
      get copyWith => _PaymentMethodModelCopyWithImpl(
          this as PaymentMethodModel, $identity, $identity);
  @override
  String toString() {
    return PaymentMethodModelMapper.ensureInitialized()
        .stringifyValue(this as PaymentMethodModel);
  }

  @override
  bool operator ==(Object other) {
    return PaymentMethodModelMapper.ensureInitialized()
        .equalsValue(this as PaymentMethodModel, other);
  }

  @override
  int get hashCode {
    return PaymentMethodModelMapper.ensureInitialized()
        .hashValue(this as PaymentMethodModel);
  }
}

extension PaymentMethodModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PaymentMethodModel, $Out> {
  PaymentMethodModelCopyWith<$R, PaymentMethodModel, $Out>
      get $asPaymentMethodModel =>
          $base.as((v, t, t2) => _PaymentMethodModelCopyWithImpl(v, t, t2));
}

abstract class PaymentMethodModelCopyWith<$R, $In extends PaymentMethodModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {int? branchId,
      String? channelCode,
      String? image,
      String? paymentChannel,
      String? paymentMethodId});
  PaymentMethodModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PaymentMethodModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PaymentMethodModel, $Out>
    implements PaymentMethodModelCopyWith<$R, PaymentMethodModel, $Out> {
  _PaymentMethodModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PaymentMethodModel> $mapper =
      PaymentMethodModelMapper.ensureInitialized();
  @override
  $R call(
          {int? branchId,
          String? channelCode,
          Object? image = $none,
          String? paymentChannel,
          String? paymentMethodId}) =>
      $apply(FieldCopyWithData({
        if (branchId != null) #branchId: branchId,
        if (channelCode != null) #channelCode: channelCode,
        if (image != $none) #image: image,
        if (paymentChannel != null) #paymentChannel: paymentChannel,
        if (paymentMethodId != null) #paymentMethodId: paymentMethodId
      }));
  @override
  PaymentMethodModel $make(CopyWithData data) => PaymentMethodModel(
      branchId: data.get(#branchId, or: $value.branchId),
      channelCode: data.get(#channelCode, or: $value.channelCode),
      image: data.get(#image, or: $value.image),
      paymentChannel: data.get(#paymentChannel, or: $value.paymentChannel),
      paymentMethodId: data.get(#paymentMethodId, or: $value.paymentMethodId));

  @override
  PaymentMethodModelCopyWith<$R2, PaymentMethodModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PaymentMethodModelCopyWithImpl($value, $cast, t);
}

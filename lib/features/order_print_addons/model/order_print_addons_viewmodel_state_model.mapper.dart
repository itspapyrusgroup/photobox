// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order_print_addons_viewmodel_state_model.dart';

class OrderPrintAddonsViewmodelStateModelMapper
    extends ClassMapperBase<OrderPrintAddonsViewmodelStateModel> {
  OrderPrintAddonsViewmodelStateModelMapper._();

  static OrderPrintAddonsViewmodelStateModelMapper? _instance;
  static OrderPrintAddonsViewmodelStateModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = OrderPrintAddonsViewmodelStateModelMapper._());
      TransactionModelMapper.ensureInitialized();
      OrderModelMapper.ensureInitialized();
      OrderPaymentInvoiceModelMapper.ensureInitialized();
      PhotosSubmitResponseDataModelMapper.ensureInitialized();
      PrintAddonApplicationModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'OrderPrintAddonsViewmodelStateModel';

  static TransactionModel _$transaction(
          OrderPrintAddonsViewmodelStateModel v) =>
      v.transaction;
  static const Field<OrderPrintAddonsViewmodelStateModel, TransactionModel>
      _f$transaction = Field('transaction', _$transaction);
  static OrderModel _$order(OrderPrintAddonsViewmodelStateModel v) => v.order;
  static const Field<OrderPrintAddonsViewmodelStateModel, OrderModel> _f$order =
      Field('order', _$order);
  static OrderPaymentInvoiceModel? _$orderPaymentInvoice(
          OrderPrintAddonsViewmodelStateModel v) =>
      v.orderPaymentInvoice;
  static const Field<OrderPrintAddonsViewmodelStateModel,
          OrderPaymentInvoiceModel> _f$orderPaymentInvoice =
      Field('orderPaymentInvoice', _$orderPaymentInvoice,
          key: 'order_payment_invoice', opt: true);
  static List<PhotosSubmitResponseDataModel>? _$photoSubmissionResponse(
          OrderPrintAddonsViewmodelStateModel v) =>
      v.photoSubmissionResponse;
  static const Field<OrderPrintAddonsViewmodelStateModel,
          List<PhotosSubmitResponseDataModel>> _f$photoSubmissionResponse =
      Field('photoSubmissionResponse', _$photoSubmissionResponse,
          key: 'photo_submission_response', opt: true);
  static List<PrintAddonApplicationModel> _$applications(
          OrderPrintAddonsViewmodelStateModel v) =>
      v.applications;
  static const Field<OrderPrintAddonsViewmodelStateModel,
          List<PrintAddonApplicationModel>> _f$applications =
      Field('applications', _$applications);

  @override
  final MappableFields<OrderPrintAddonsViewmodelStateModel> fields = const {
    #transaction: _f$transaction,
    #order: _f$order,
    #orderPaymentInvoice: _f$orderPaymentInvoice,
    #photoSubmissionResponse: _f$photoSubmissionResponse,
    #applications: _f$applications,
  };

  static OrderPrintAddonsViewmodelStateModel _instantiate(DecodingData data) {
    return OrderPrintAddonsViewmodelStateModel(
        transaction: data.dec(_f$transaction),
        order: data.dec(_f$order),
        orderPaymentInvoice: data.dec(_f$orderPaymentInvoice),
        photoSubmissionResponse: data.dec(_f$photoSubmissionResponse),
        applications: data.dec(_f$applications));
  }

  @override
  final Function instantiate = _instantiate;

  static OrderPrintAddonsViewmodelStateModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized()
        .decodeMap<OrderPrintAddonsViewmodelStateModel>(map);
  }

  static OrderPrintAddonsViewmodelStateModel fromJson(String json) {
    return ensureInitialized()
        .decodeJson<OrderPrintAddonsViewmodelStateModel>(json);
  }
}

mixin OrderPrintAddonsViewmodelStateModelMappable {
  String toJson() {
    return OrderPrintAddonsViewmodelStateModelMapper.ensureInitialized()
        .encodeJson<OrderPrintAddonsViewmodelStateModel>(
            this as OrderPrintAddonsViewmodelStateModel);
  }

  Map<String, dynamic> toMap() {
    return OrderPrintAddonsViewmodelStateModelMapper.ensureInitialized()
        .encodeMap<OrderPrintAddonsViewmodelStateModel>(
            this as OrderPrintAddonsViewmodelStateModel);
  }

  OrderPrintAddonsViewmodelStateModelCopyWith<
          OrderPrintAddonsViewmodelStateModel,
          OrderPrintAddonsViewmodelStateModel,
          OrderPrintAddonsViewmodelStateModel>
      get copyWith => _OrderPrintAddonsViewmodelStateModelCopyWithImpl(
          this as OrderPrintAddonsViewmodelStateModel, $identity, $identity);
  @override
  String toString() {
    return OrderPrintAddonsViewmodelStateModelMapper.ensureInitialized()
        .stringifyValue(this as OrderPrintAddonsViewmodelStateModel);
  }

  @override
  bool operator ==(Object other) {
    return OrderPrintAddonsViewmodelStateModelMapper.ensureInitialized()
        .equalsValue(this as OrderPrintAddonsViewmodelStateModel, other);
  }

  @override
  int get hashCode {
    return OrderPrintAddonsViewmodelStateModelMapper.ensureInitialized()
        .hashValue(this as OrderPrintAddonsViewmodelStateModel);
  }
}

extension OrderPrintAddonsViewmodelStateModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, OrderPrintAddonsViewmodelStateModel, $Out> {
  OrderPrintAddonsViewmodelStateModelCopyWith<$R,
          OrderPrintAddonsViewmodelStateModel, $Out>
      get $asOrderPrintAddonsViewmodelStateModel => $base.as((v, t, t2) =>
          _OrderPrintAddonsViewmodelStateModelCopyWithImpl(v, t, t2));
}

abstract class OrderPrintAddonsViewmodelStateModelCopyWith<
    $R,
    $In extends OrderPrintAddonsViewmodelStateModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  TransactionModelCopyWith<$R, TransactionModel, TransactionModel>
      get transaction;
  OrderModelCopyWith<$R, OrderModel, OrderModel> get order;
  OrderPaymentInvoiceModelCopyWith<$R, OrderPaymentInvoiceModel,
      OrderPaymentInvoiceModel>? get orderPaymentInvoice;
  ListCopyWith<
      $R,
      PhotosSubmitResponseDataModel,
      PhotosSubmitResponseDataModelCopyWith<$R, PhotosSubmitResponseDataModel,
          PhotosSubmitResponseDataModel>>? get photoSubmissionResponse;
  ListCopyWith<
      $R,
      PrintAddonApplicationModel,
      PrintAddonApplicationModelCopyWith<$R, PrintAddonApplicationModel,
          PrintAddonApplicationModel>> get applications;
  $R call(
      {TransactionModel? transaction,
      OrderModel? order,
      OrderPaymentInvoiceModel? orderPaymentInvoice,
      List<PhotosSubmitResponseDataModel>? photoSubmissionResponse,
      List<PrintAddonApplicationModel>? applications});
  OrderPrintAddonsViewmodelStateModelCopyWith<$R2, $In, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _OrderPrintAddonsViewmodelStateModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OrderPrintAddonsViewmodelStateModel, $Out>
    implements
        OrderPrintAddonsViewmodelStateModelCopyWith<$R,
            OrderPrintAddonsViewmodelStateModel, $Out> {
  _OrderPrintAddonsViewmodelStateModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OrderPrintAddonsViewmodelStateModel> $mapper =
      OrderPrintAddonsViewmodelStateModelMapper.ensureInitialized();
  @override
  TransactionModelCopyWith<$R, TransactionModel, TransactionModel>
      get transaction =>
          $value.transaction.copyWith.$chain((v) => call(transaction: v));
  @override
  OrderModelCopyWith<$R, OrderModel, OrderModel> get order =>
      $value.order.copyWith.$chain((v) => call(order: v));
  @override
  OrderPaymentInvoiceModelCopyWith<$R, OrderPaymentInvoiceModel,
          OrderPaymentInvoiceModel>?
      get orderPaymentInvoice => $value.orderPaymentInvoice?.copyWith
          .$chain((v) => call(orderPaymentInvoice: v));
  @override
  ListCopyWith<
      $R,
      PhotosSubmitResponseDataModel,
      PhotosSubmitResponseDataModelCopyWith<$R, PhotosSubmitResponseDataModel,
          PhotosSubmitResponseDataModel>>? get photoSubmissionResponse =>
      $value.photoSubmissionResponse != null
          ? ListCopyWith(
              $value.photoSubmissionResponse!,
              (v, t) => v.copyWith.$chain(t),
              (v) => call(photoSubmissionResponse: v))
          : null;
  @override
  ListCopyWith<
      $R,
      PrintAddonApplicationModel,
      PrintAddonApplicationModelCopyWith<$R, PrintAddonApplicationModel,
          PrintAddonApplicationModel>> get applications => ListCopyWith(
      $value.applications,
      (v, t) => v.copyWith.$chain(t),
      (v) => call(applications: v));
  @override
  $R call(
          {TransactionModel? transaction,
          OrderModel? order,
          Object? orderPaymentInvoice = $none,
          Object? photoSubmissionResponse = $none,
          List<PrintAddonApplicationModel>? applications}) =>
      $apply(FieldCopyWithData({
        if (transaction != null) #transaction: transaction,
        if (order != null) #order: order,
        if (orderPaymentInvoice != $none)
          #orderPaymentInvoice: orderPaymentInvoice,
        if (photoSubmissionResponse != $none)
          #photoSubmissionResponse: photoSubmissionResponse,
        if (applications != null) #applications: applications
      }));
  @override
  OrderPrintAddonsViewmodelStateModel $make(CopyWithData data) =>
      OrderPrintAddonsViewmodelStateModel(
          transaction: data.get(#transaction, or: $value.transaction),
          order: data.get(#order, or: $value.order),
          orderPaymentInvoice:
              data.get(#orderPaymentInvoice, or: $value.orderPaymentInvoice),
          photoSubmissionResponse: data.get(#photoSubmissionResponse,
              or: $value.photoSubmissionResponse),
          applications: data.get(#applications, or: $value.applications));

  @override
  OrderPrintAddonsViewmodelStateModelCopyWith<$R2,
      OrderPrintAddonsViewmodelStateModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _OrderPrintAddonsViewmodelStateModelCopyWithImpl($value, $cast, t);
}

class PrintAddonApplicationModelMapper
    extends ClassMapperBase<PrintAddonApplicationModel> {
  PrintAddonApplicationModelMapper._();

  static PrintAddonApplicationModelMapper? _instance;
  static PrintAddonApplicationModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = PrintAddonApplicationModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'PrintAddonApplicationModel';

  static String _$photoId(PrintAddonApplicationModel v) => v.photoId;
  static const Field<PrintAddonApplicationModel, String> _f$photoId =
      Field('photoId', _$photoId, key: 'photo_id');
  static String _$photoUrl(PrintAddonApplicationModel v) => v.photoUrl;
  static const Field<PrintAddonApplicationModel, String> _f$photoUrl =
      Field('photoUrl', _$photoUrl, key: 'photo_url');
  static int _$photoPaperQty(PrintAddonApplicationModel v) => v.photoPaperQty;
  static const Field<PrintAddonApplicationModel, int> _f$photoPaperQty = Field(
      'photoPaperQty', _$photoPaperQty,
      key: 'photo_paper_qty', opt: true, def: 0);
  static int _$stickerQty(PrintAddonApplicationModel v) => v.stickerQty;
  static const Field<PrintAddonApplicationModel, int> _f$stickerQty =
      Field('stickerQty', _$stickerQty, key: 'sticker_qty', opt: true, def: 0);
  static int _$keyChainQty(PrintAddonApplicationModel v) => v.keyChainQty;
  static const Field<PrintAddonApplicationModel, int> _f$keyChainQty = Field(
      'keyChainQty', _$keyChainQty,
      key: 'key_chain_qty', opt: true, def: 0);
  static int _$posterQty(PrintAddonApplicationModel v) => v.posterQty;
  static const Field<PrintAddonApplicationModel, int> _f$posterQty =
      Field('posterQty', _$posterQty, key: 'poster_qty', opt: true, def: 0);

  @override
  final MappableFields<PrintAddonApplicationModel> fields = const {
    #photoId: _f$photoId,
    #photoUrl: _f$photoUrl,
    #photoPaperQty: _f$photoPaperQty,
    #stickerQty: _f$stickerQty,
    #keyChainQty: _f$keyChainQty,
    #posterQty: _f$posterQty,
  };

  static PrintAddonApplicationModel _instantiate(DecodingData data) {
    return PrintAddonApplicationModel(
        photoId: data.dec(_f$photoId),
        photoUrl: data.dec(_f$photoUrl),
        photoPaperQty: data.dec(_f$photoPaperQty),
        stickerQty: data.dec(_f$stickerQty),
        keyChainQty: data.dec(_f$keyChainQty),
        posterQty: data.dec(_f$posterQty));
  }

  @override
  final Function instantiate = _instantiate;

  static PrintAddonApplicationModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PrintAddonApplicationModel>(map);
  }

  static PrintAddonApplicationModel fromJson(String json) {
    return ensureInitialized().decodeJson<PrintAddonApplicationModel>(json);
  }
}

mixin PrintAddonApplicationModelMappable {
  String toJson() {
    return PrintAddonApplicationModelMapper.ensureInitialized()
        .encodeJson<PrintAddonApplicationModel>(
            this as PrintAddonApplicationModel);
  }

  Map<String, dynamic> toMap() {
    return PrintAddonApplicationModelMapper.ensureInitialized()
        .encodeMap<PrintAddonApplicationModel>(
            this as PrintAddonApplicationModel);
  }

  PrintAddonApplicationModelCopyWith<PrintAddonApplicationModel,
          PrintAddonApplicationModel, PrintAddonApplicationModel>
      get copyWith => _PrintAddonApplicationModelCopyWithImpl(
          this as PrintAddonApplicationModel, $identity, $identity);
  @override
  String toString() {
    return PrintAddonApplicationModelMapper.ensureInitialized()
        .stringifyValue(this as PrintAddonApplicationModel);
  }

  @override
  bool operator ==(Object other) {
    return PrintAddonApplicationModelMapper.ensureInitialized()
        .equalsValue(this as PrintAddonApplicationModel, other);
  }

  @override
  int get hashCode {
    return PrintAddonApplicationModelMapper.ensureInitialized()
        .hashValue(this as PrintAddonApplicationModel);
  }
}

extension PrintAddonApplicationModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PrintAddonApplicationModel, $Out> {
  PrintAddonApplicationModelCopyWith<$R, PrintAddonApplicationModel, $Out>
      get $asPrintAddonApplicationModel => $base
          .as((v, t, t2) => _PrintAddonApplicationModelCopyWithImpl(v, t, t2));
}

abstract class PrintAddonApplicationModelCopyWith<
    $R,
    $In extends PrintAddonApplicationModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? photoId,
      String? photoUrl,
      int? photoPaperQty,
      int? stickerQty,
      int? keyChainQty,
      int? posterQty});
  PrintAddonApplicationModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PrintAddonApplicationModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PrintAddonApplicationModel, $Out>
    implements
        PrintAddonApplicationModelCopyWith<$R, PrintAddonApplicationModel,
            $Out> {
  _PrintAddonApplicationModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PrintAddonApplicationModel> $mapper =
      PrintAddonApplicationModelMapper.ensureInitialized();
  @override
  $R call(
          {String? photoId,
          String? photoUrl,
          int? photoPaperQty,
          int? stickerQty,
          int? keyChainQty,
          int? posterQty}) =>
      $apply(FieldCopyWithData({
        if (photoId != null) #photoId: photoId,
        if (photoUrl != null) #photoUrl: photoUrl,
        if (photoPaperQty != null) #photoPaperQty: photoPaperQty,
        if (stickerQty != null) #stickerQty: stickerQty,
        if (keyChainQty != null) #keyChainQty: keyChainQty,
        if (posterQty != null) #posterQty: posterQty
      }));
  @override
  PrintAddonApplicationModel $make(CopyWithData data) =>
      PrintAddonApplicationModel(
          photoId: data.get(#photoId, or: $value.photoId),
          photoUrl: data.get(#photoUrl, or: $value.photoUrl),
          photoPaperQty: data.get(#photoPaperQty, or: $value.photoPaperQty),
          stickerQty: data.get(#stickerQty, or: $value.stickerQty),
          keyChainQty: data.get(#keyChainQty, or: $value.keyChainQty),
          posterQty: data.get(#posterQty, or: $value.posterQty));

  @override
  PrintAddonApplicationModelCopyWith<$R2, PrintAddonApplicationModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _PrintAddonApplicationModelCopyWithImpl($value, $cast, t);
}

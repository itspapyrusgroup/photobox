// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'transaction_photos_print_model.dart';

class TransactionPhotosPrintModelMapper
    extends ClassMapperBase<TransactionPhotosPrintModel> {
  TransactionPhotosPrintModelMapper._();

  static TransactionPhotosPrintModelMapper? _instance;
  static TransactionPhotosPrintModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = TransactionPhotosPrintModelMapper._());
      PhotoModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'TransactionPhotosPrintModel';

  static String _$transactionId(TransactionPhotosPrintModel v) =>
      v.transactionId;
  static const Field<TransactionPhotosPrintModel, String> _f$transactionId =
      Field('transactionId', _$transactionId, key: 'transaction_id');
  static List<PhotoModel> _$defaultPrints(TransactionPhotosPrintModel v) =>
      v.defaultPrints;
  static const Field<TransactionPhotosPrintModel, List<PhotoModel>>
      _f$defaultPrints =
      Field('defaultPrints', _$defaultPrints, key: 'default_prints');
  static List<PhotoModel> _$addonPrints(TransactionPhotosPrintModel v) =>
      v.addonPrints;
  static const Field<TransactionPhotosPrintModel, List<PhotoModel>>
      _f$addonPrints = Field('addonPrints', _$addonPrints, key: 'addon_prints');

  @override
  final MappableFields<TransactionPhotosPrintModel> fields = const {
    #transactionId: _f$transactionId,
    #defaultPrints: _f$defaultPrints,
    #addonPrints: _f$addonPrints,
  };

  static TransactionPhotosPrintModel _instantiate(DecodingData data) {
    return TransactionPhotosPrintModel(
        transactionId: data.dec(_f$transactionId),
        defaultPrints: data.dec(_f$defaultPrints),
        addonPrints: data.dec(_f$addonPrints));
  }

  @override
  final Function instantiate = _instantiate;

  static TransactionPhotosPrintModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<TransactionPhotosPrintModel>(map);
  }

  static TransactionPhotosPrintModel fromJson(String json) {
    return ensureInitialized().decodeJson<TransactionPhotosPrintModel>(json);
  }
}

mixin TransactionPhotosPrintModelMappable {
  String toJson() {
    return TransactionPhotosPrintModelMapper.ensureInitialized()
        .encodeJson<TransactionPhotosPrintModel>(
            this as TransactionPhotosPrintModel);
  }

  Map<String, dynamic> toMap() {
    return TransactionPhotosPrintModelMapper.ensureInitialized()
        .encodeMap<TransactionPhotosPrintModel>(
            this as TransactionPhotosPrintModel);
  }

  TransactionPhotosPrintModelCopyWith<TransactionPhotosPrintModel,
          TransactionPhotosPrintModel, TransactionPhotosPrintModel>
      get copyWith => _TransactionPhotosPrintModelCopyWithImpl(
          this as TransactionPhotosPrintModel, $identity, $identity);
  @override
  String toString() {
    return TransactionPhotosPrintModelMapper.ensureInitialized()
        .stringifyValue(this as TransactionPhotosPrintModel);
  }

  @override
  bool operator ==(Object other) {
    return TransactionPhotosPrintModelMapper.ensureInitialized()
        .equalsValue(this as TransactionPhotosPrintModel, other);
  }

  @override
  int get hashCode {
    return TransactionPhotosPrintModelMapper.ensureInitialized()
        .hashValue(this as TransactionPhotosPrintModel);
  }
}

extension TransactionPhotosPrintModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, TransactionPhotosPrintModel, $Out> {
  TransactionPhotosPrintModelCopyWith<$R, TransactionPhotosPrintModel, $Out>
      get $asTransactionPhotosPrintModel => $base
          .as((v, t, t2) => _TransactionPhotosPrintModelCopyWithImpl(v, t, t2));
}

abstract class TransactionPhotosPrintModelCopyWith<
    $R,
    $In extends TransactionPhotosPrintModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, PhotoModel, PhotoModelCopyWith<$R, PhotoModel, PhotoModel>>
      get defaultPrints;
  ListCopyWith<$R, PhotoModel, PhotoModelCopyWith<$R, PhotoModel, PhotoModel>>
      get addonPrints;
  $R call(
      {String? transactionId,
      List<PhotoModel>? defaultPrints,
      List<PhotoModel>? addonPrints});
  TransactionPhotosPrintModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _TransactionPhotosPrintModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, TransactionPhotosPrintModel, $Out>
    implements
        TransactionPhotosPrintModelCopyWith<$R, TransactionPhotosPrintModel,
            $Out> {
  _TransactionPhotosPrintModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<TransactionPhotosPrintModel> $mapper =
      TransactionPhotosPrintModelMapper.ensureInitialized();
  @override
  ListCopyWith<$R, PhotoModel, PhotoModelCopyWith<$R, PhotoModel, PhotoModel>>
      get defaultPrints => ListCopyWith($value.defaultPrints,
          (v, t) => v.copyWith.$chain(t), (v) => call(defaultPrints: v));
  @override
  ListCopyWith<$R, PhotoModel, PhotoModelCopyWith<$R, PhotoModel, PhotoModel>>
      get addonPrints => ListCopyWith($value.addonPrints,
          (v, t) => v.copyWith.$chain(t), (v) => call(addonPrints: v));
  @override
  $R call(
          {String? transactionId,
          List<PhotoModel>? defaultPrints,
          List<PhotoModel>? addonPrints}) =>
      $apply(FieldCopyWithData({
        if (transactionId != null) #transactionId: transactionId,
        if (defaultPrints != null) #defaultPrints: defaultPrints,
        if (addonPrints != null) #addonPrints: addonPrints
      }));
  @override
  TransactionPhotosPrintModel $make(CopyWithData data) =>
      TransactionPhotosPrintModel(
          transactionId: data.get(#transactionId, or: $value.transactionId),
          defaultPrints: data.get(#defaultPrints, or: $value.defaultPrints),
          addonPrints: data.get(#addonPrints, or: $value.addonPrints));

  @override
  TransactionPhotosPrintModelCopyWith<$R2, TransactionPhotosPrintModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _TransactionPhotosPrintModelCopyWithImpl($value, $cast, t);
}

class PhotoModelMapper extends ClassMapperBase<PhotoModel> {
  PhotoModelMapper._();

  static PhotoModelMapper? _instance;
  static PhotoModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PhotoModelMapper._());
      PrintTypeMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PhotoModel';

  static String _$photoId(PhotoModel v) => v.photoId;
  static const Field<PhotoModel, String> _f$photoId =
      Field('photoId', _$photoId, key: 'photo_id');
  static String _$photoUrl(PhotoModel v) => v.photoUrl;
  static const Field<PhotoModel, String> _f$photoUrl =
      Field('photoUrl', _$photoUrl, key: 'photo_url');
  static PrintType _$printType(PhotoModel v) => v.printType;
  static const Field<PhotoModel, PrintType> _f$printType =
      Field('printType', _$printType, key: 'print_type');
  static int _$quantity(PhotoModel v) => v.quantity;
  static const Field<PhotoModel, int> _f$quantity =
      Field('quantity', _$quantity);

  @override
  final MappableFields<PhotoModel> fields = const {
    #photoId: _f$photoId,
    #photoUrl: _f$photoUrl,
    #printType: _f$printType,
    #quantity: _f$quantity,
  };

  static PhotoModel _instantiate(DecodingData data) {
    return PhotoModel(
        photoId: data.dec(_f$photoId),
        photoUrl: data.dec(_f$photoUrl),
        printType: data.dec(_f$printType),
        quantity: data.dec(_f$quantity));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotoModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PhotoModel>(map);
  }

  static PhotoModel fromJson(String json) {
    return ensureInitialized().decodeJson<PhotoModel>(json);
  }
}

mixin PhotoModelMappable {
  String toJson() {
    return PhotoModelMapper.ensureInitialized()
        .encodeJson<PhotoModel>(this as PhotoModel);
  }

  Map<String, dynamic> toMap() {
    return PhotoModelMapper.ensureInitialized()
        .encodeMap<PhotoModel>(this as PhotoModel);
  }

  PhotoModelCopyWith<PhotoModel, PhotoModel, PhotoModel> get copyWith =>
      _PhotoModelCopyWithImpl(this as PhotoModel, $identity, $identity);
  @override
  String toString() {
    return PhotoModelMapper.ensureInitialized()
        .stringifyValue(this as PhotoModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotoModelMapper.ensureInitialized()
        .equalsValue(this as PhotoModel, other);
  }

  @override
  int get hashCode {
    return PhotoModelMapper.ensureInitialized().hashValue(this as PhotoModel);
  }
}

extension PhotoModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotoModel, $Out> {
  PhotoModelCopyWith<$R, PhotoModel, $Out> get $asPhotoModel =>
      $base.as((v, t, t2) => _PhotoModelCopyWithImpl(v, t, t2));
}

abstract class PhotoModelCopyWith<$R, $In extends PhotoModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? photoId, String? photoUrl, PrintType? printType, int? quantity});
  PhotoModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _PhotoModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotoModel, $Out>
    implements PhotoModelCopyWith<$R, PhotoModel, $Out> {
  _PhotoModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotoModel> $mapper =
      PhotoModelMapper.ensureInitialized();
  @override
  $R call(
          {String? photoId,
          String? photoUrl,
          PrintType? printType,
          int? quantity}) =>
      $apply(FieldCopyWithData({
        if (photoId != null) #photoId: photoId,
        if (photoUrl != null) #photoUrl: photoUrl,
        if (printType != null) #printType: printType,
        if (quantity != null) #quantity: quantity
      }));
  @override
  PhotoModel $make(CopyWithData data) => PhotoModel(
      photoId: data.get(#photoId, or: $value.photoId),
      photoUrl: data.get(#photoUrl, or: $value.photoUrl),
      printType: data.get(#printType, or: $value.printType),
      quantity: data.get(#quantity, or: $value.quantity));

  @override
  PhotoModelCopyWith<$R2, PhotoModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PhotoModelCopyWithImpl($value, $cast, t);
}

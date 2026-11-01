// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'photos_print_request_model.dart';

class PhotosPrintRequestModelMapper
    extends ClassMapperBase<PhotosPrintRequestModel> {
  PhotosPrintRequestModelMapper._();

  static PhotosPrintRequestModelMapper? _instance;
  static PhotosPrintRequestModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = PhotosPrintRequestModelMapper._());
      PhotosPrintRequestPhotoModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PhotosPrintRequestModel';

  static String _$transactionId(PhotosPrintRequestModel v) => v.transactionId;
  static const Field<PhotosPrintRequestModel, String> _f$transactionId =
      Field('transactionId', _$transactionId, key: 'transaction_id');
  static bool _$autoPrint(PhotosPrintRequestModel v) => v.autoPrint;
  static const Field<PhotosPrintRequestModel, bool> _f$autoPrint =
      Field('autoPrint', _$autoPrint, key: 'auto_print');
  static String _$printerName(PhotosPrintRequestModel v) => v.printerName;
  static const Field<PhotosPrintRequestModel, String> _f$printerName =
      Field('printerName', _$printerName, key: 'printer_name');
  static List<PhotosPrintRequestPhotoModel> _$photos(
          PhotosPrintRequestModel v) =>
      v.photos;
  static const Field<PhotosPrintRequestModel,
      List<PhotosPrintRequestPhotoModel>> _f$photos = Field('photos', _$photos);

  @override
  final MappableFields<PhotosPrintRequestModel> fields = const {
    #transactionId: _f$transactionId,
    #autoPrint: _f$autoPrint,
    #printerName: _f$printerName,
    #photos: _f$photos,
  };

  static PhotosPrintRequestModel _instantiate(DecodingData data) {
    return PhotosPrintRequestModel(
        transactionId: data.dec(_f$transactionId),
        autoPrint: data.dec(_f$autoPrint),
        printerName: data.dec(_f$printerName),
        photos: data.dec(_f$photos));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotosPrintRequestModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PhotosPrintRequestModel>(map);
  }

  static PhotosPrintRequestModel fromJson(String json) {
    return ensureInitialized().decodeJson<PhotosPrintRequestModel>(json);
  }
}

mixin PhotosPrintRequestModelMappable {
  String toJson() {
    return PhotosPrintRequestModelMapper.ensureInitialized()
        .encodeJson<PhotosPrintRequestModel>(this as PhotosPrintRequestModel);
  }

  Map<String, dynamic> toMap() {
    return PhotosPrintRequestModelMapper.ensureInitialized()
        .encodeMap<PhotosPrintRequestModel>(this as PhotosPrintRequestModel);
  }

  PhotosPrintRequestModelCopyWith<PhotosPrintRequestModel,
          PhotosPrintRequestModel, PhotosPrintRequestModel>
      get copyWith => _PhotosPrintRequestModelCopyWithImpl(
          this as PhotosPrintRequestModel, $identity, $identity);
  @override
  String toString() {
    return PhotosPrintRequestModelMapper.ensureInitialized()
        .stringifyValue(this as PhotosPrintRequestModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotosPrintRequestModelMapper.ensureInitialized()
        .equalsValue(this as PhotosPrintRequestModel, other);
  }

  @override
  int get hashCode {
    return PhotosPrintRequestModelMapper.ensureInitialized()
        .hashValue(this as PhotosPrintRequestModel);
  }
}

extension PhotosPrintRequestModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotosPrintRequestModel, $Out> {
  PhotosPrintRequestModelCopyWith<$R, PhotosPrintRequestModel, $Out>
      get $asPhotosPrintRequestModel => $base
          .as((v, t, t2) => _PhotosPrintRequestModelCopyWithImpl(v, t, t2));
}

abstract class PhotosPrintRequestModelCopyWith<
    $R,
    $In extends PhotosPrintRequestModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get photos;
  $R call(
      {String? transactionId,
      bool? autoPrint,
      String? printerName,
      List<PhotosPrintRequestPhotoModel>? photos});
  PhotosPrintRequestModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PhotosPrintRequestModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotosPrintRequestModel, $Out>
    implements
        PhotosPrintRequestModelCopyWith<$R, PhotosPrintRequestModel, $Out> {
  _PhotosPrintRequestModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotosPrintRequestModel> $mapper =
      PhotosPrintRequestModelMapper.ensureInitialized();
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get photos => ListCopyWith(
      $value.photos, (v, t) => v.copyWith.$chain(t), (v) => call(photos: v));
  @override
  $R call(
          {String? transactionId,
          bool? autoPrint,
          String? printerName,
          List<PhotosPrintRequestPhotoModel>? photos}) =>
      $apply(FieldCopyWithData({
        if (transactionId != null) #transactionId: transactionId,
        if (autoPrint != null) #autoPrint: autoPrint,
        if (printerName != null) #printerName: printerName,
        if (photos != null) #photos: photos
      }));
  @override
  PhotosPrintRequestModel $make(CopyWithData data) => PhotosPrintRequestModel(
      transactionId: data.get(#transactionId, or: $value.transactionId),
      autoPrint: data.get(#autoPrint, or: $value.autoPrint),
      printerName: data.get(#printerName, or: $value.printerName),
      photos: data.get(#photos, or: $value.photos));

  @override
  PhotosPrintRequestModelCopyWith<$R2, PhotosPrintRequestModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _PhotosPrintRequestModelCopyWithImpl($value, $cast, t);
}

class PhotosPrintRequestPhotoModelMapper
    extends ClassMapperBase<PhotosPrintRequestPhotoModel> {
  PhotosPrintRequestPhotoModelMapper._();

  static PhotosPrintRequestPhotoModelMapper? _instance;
  static PhotosPrintRequestPhotoModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = PhotosPrintRequestPhotoModelMapper._());
      PrintTypeMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PhotosPrintRequestPhotoModel';

  static String _$photoId(PhotosPrintRequestPhotoModel v) => v.photoId;
  static const Field<PhotosPrintRequestPhotoModel, String> _f$photoId =
      Field('photoId', _$photoId, key: 'photo_id');
  static String _$photoUrl(PhotosPrintRequestPhotoModel v) => v.photoUrl;
  static const Field<PhotosPrintRequestPhotoModel, String> _f$photoUrl =
      Field('photoUrl', _$photoUrl, key: 'photo_url');
  static PrintType _$printType(PhotosPrintRequestPhotoModel v) => v.printType;
  static const Field<PhotosPrintRequestPhotoModel, PrintType> _f$printType =
      Field('printType', _$printType, key: 'print_type');
  static int _$quantity(PhotosPrintRequestPhotoModel v) => v.quantity;
  static const Field<PhotosPrintRequestPhotoModel, int> _f$quantity =
      Field('quantity', _$quantity);

  @override
  final MappableFields<PhotosPrintRequestPhotoModel> fields = const {
    #photoId: _f$photoId,
    #photoUrl: _f$photoUrl,
    #printType: _f$printType,
    #quantity: _f$quantity,
  };

  static PhotosPrintRequestPhotoModel _instantiate(DecodingData data) {
    return PhotosPrintRequestPhotoModel(
        photoId: data.dec(_f$photoId),
        photoUrl: data.dec(_f$photoUrl),
        printType: data.dec(_f$printType),
        quantity: data.dec(_f$quantity));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotosPrintRequestPhotoModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PhotosPrintRequestPhotoModel>(map);
  }

  static PhotosPrintRequestPhotoModel fromJson(String json) {
    return ensureInitialized().decodeJson<PhotosPrintRequestPhotoModel>(json);
  }
}

mixin PhotosPrintRequestPhotoModelMappable {
  String toJson() {
    return PhotosPrintRequestPhotoModelMapper.ensureInitialized()
        .encodeJson<PhotosPrintRequestPhotoModel>(
            this as PhotosPrintRequestPhotoModel);
  }

  Map<String, dynamic> toMap() {
    return PhotosPrintRequestPhotoModelMapper.ensureInitialized()
        .encodeMap<PhotosPrintRequestPhotoModel>(
            this as PhotosPrintRequestPhotoModel);
  }

  PhotosPrintRequestPhotoModelCopyWith<PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel, PhotosPrintRequestPhotoModel>
      get copyWith => _PhotosPrintRequestPhotoModelCopyWithImpl(
          this as PhotosPrintRequestPhotoModel, $identity, $identity);
  @override
  String toString() {
    return PhotosPrintRequestPhotoModelMapper.ensureInitialized()
        .stringifyValue(this as PhotosPrintRequestPhotoModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotosPrintRequestPhotoModelMapper.ensureInitialized()
        .equalsValue(this as PhotosPrintRequestPhotoModel, other);
  }

  @override
  int get hashCode {
    return PhotosPrintRequestPhotoModelMapper.ensureInitialized()
        .hashValue(this as PhotosPrintRequestPhotoModel);
  }
}

extension PhotosPrintRequestPhotoModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotosPrintRequestPhotoModel, $Out> {
  PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel, $Out>
      get $asPhotosPrintRequestPhotoModel => $base.as(
          (v, t, t2) => _PhotosPrintRequestPhotoModelCopyWithImpl(v, t, t2));
}

abstract class PhotosPrintRequestPhotoModelCopyWith<
    $R,
    $In extends PhotosPrintRequestPhotoModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? photoId, String? photoUrl, PrintType? printType, int? quantity});
  PhotosPrintRequestPhotoModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PhotosPrintRequestPhotoModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotosPrintRequestPhotoModel, $Out>
    implements
        PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
            $Out> {
  _PhotosPrintRequestPhotoModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotosPrintRequestPhotoModel> $mapper =
      PhotosPrintRequestPhotoModelMapper.ensureInitialized();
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
  PhotosPrintRequestPhotoModel $make(CopyWithData data) =>
      PhotosPrintRequestPhotoModel(
          photoId: data.get(#photoId, or: $value.photoId),
          photoUrl: data.get(#photoUrl, or: $value.photoUrl),
          printType: data.get(#printType, or: $value.printType),
          quantity: data.get(#quantity, or: $value.quantity));

  @override
  PhotosPrintRequestPhotoModelCopyWith<$R2, PhotosPrintRequestPhotoModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _PhotosPrintRequestPhotoModelCopyWithImpl($value, $cast, t);
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'photos_submit_response_model.dart';

class PhotosSubmitResponseDataModelMapper
    extends ClassMapperBase<PhotosSubmitResponseDataModel> {
  PhotosSubmitResponseDataModelMapper._();

  static PhotosSubmitResponseDataModelMapper? _instance;
  static PhotosSubmitResponseDataModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = PhotosSubmitResponseDataModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'PhotosSubmitResponseDataModel';

  static String _$photoId(PhotosSubmitResponseDataModel v) => v.photoId;
  static const Field<PhotosSubmitResponseDataModel, String> _f$photoId =
      Field('photoId', _$photoId, key: 'photo_id');
  static String _$photoUrl(PhotosSubmitResponseDataModel v) => v.photoUrl;
  static const Field<PhotosSubmitResponseDataModel, String> _f$photoUrl =
      Field('photoUrl', _$photoUrl, key: 'photo_url');
  static String _$transactionId(PhotosSubmitResponseDataModel v) =>
      v.transactionId;
  static const Field<PhotosSubmitResponseDataModel, String> _f$transactionId =
      Field('transactionId', _$transactionId, key: 'transaction_id');
  static String _$deviceIp(PhotosSubmitResponseDataModel v) => v.deviceIp;
  static const Field<PhotosSubmitResponseDataModel, String> _f$deviceIp =
      Field('deviceIp', _$deviceIp, key: 'device_ip');

  @override
  final MappableFields<PhotosSubmitResponseDataModel> fields = const {
    #photoId: _f$photoId,
    #photoUrl: _f$photoUrl,
    #transactionId: _f$transactionId,
    #deviceIp: _f$deviceIp,
  };

  static PhotosSubmitResponseDataModel _instantiate(DecodingData data) {
    return PhotosSubmitResponseDataModel(
        photoId: data.dec(_f$photoId),
        photoUrl: data.dec(_f$photoUrl),
        transactionId: data.dec(_f$transactionId),
        deviceIp: data.dec(_f$deviceIp));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotosSubmitResponseDataModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PhotosSubmitResponseDataModel>(map);
  }

  static PhotosSubmitResponseDataModel fromJson(String json) {
    return ensureInitialized().decodeJson<PhotosSubmitResponseDataModel>(json);
  }
}

mixin PhotosSubmitResponseDataModelMappable {
  String toJson() {
    return PhotosSubmitResponseDataModelMapper.ensureInitialized()
        .encodeJson<PhotosSubmitResponseDataModel>(
            this as PhotosSubmitResponseDataModel);
  }

  Map<String, dynamic> toMap() {
    return PhotosSubmitResponseDataModelMapper.ensureInitialized()
        .encodeMap<PhotosSubmitResponseDataModel>(
            this as PhotosSubmitResponseDataModel);
  }

  PhotosSubmitResponseDataModelCopyWith<PhotosSubmitResponseDataModel,
          PhotosSubmitResponseDataModel, PhotosSubmitResponseDataModel>
      get copyWith => _PhotosSubmitResponseDataModelCopyWithImpl(
          this as PhotosSubmitResponseDataModel, $identity, $identity);
  @override
  String toString() {
    return PhotosSubmitResponseDataModelMapper.ensureInitialized()
        .stringifyValue(this as PhotosSubmitResponseDataModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotosSubmitResponseDataModelMapper.ensureInitialized()
        .equalsValue(this as PhotosSubmitResponseDataModel, other);
  }

  @override
  int get hashCode {
    return PhotosSubmitResponseDataModelMapper.ensureInitialized()
        .hashValue(this as PhotosSubmitResponseDataModel);
  }
}

extension PhotosSubmitResponseDataModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotosSubmitResponseDataModel, $Out> {
  PhotosSubmitResponseDataModelCopyWith<$R, PhotosSubmitResponseDataModel, $Out>
      get $asPhotosSubmitResponseDataModel => $base.as(
          (v, t, t2) => _PhotosSubmitResponseDataModelCopyWithImpl(v, t, t2));
}

abstract class PhotosSubmitResponseDataModelCopyWith<
    $R,
    $In extends PhotosSubmitResponseDataModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? photoId,
      String? photoUrl,
      String? transactionId,
      String? deviceIp});
  PhotosSubmitResponseDataModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PhotosSubmitResponseDataModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotosSubmitResponseDataModel, $Out>
    implements
        PhotosSubmitResponseDataModelCopyWith<$R, PhotosSubmitResponseDataModel,
            $Out> {
  _PhotosSubmitResponseDataModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotosSubmitResponseDataModel> $mapper =
      PhotosSubmitResponseDataModelMapper.ensureInitialized();
  @override
  $R call(
          {String? photoId,
          String? photoUrl,
          String? transactionId,
          String? deviceIp}) =>
      $apply(FieldCopyWithData({
        if (photoId != null) #photoId: photoId,
        if (photoUrl != null) #photoUrl: photoUrl,
        if (transactionId != null) #transactionId: transactionId,
        if (deviceIp != null) #deviceIp: deviceIp
      }));
  @override
  PhotosSubmitResponseDataModel $make(CopyWithData data) =>
      PhotosSubmitResponseDataModel(
          photoId: data.get(#photoId, or: $value.photoId),
          photoUrl: data.get(#photoUrl, or: $value.photoUrl),
          transactionId: data.get(#transactionId, or: $value.transactionId),
          deviceIp: data.get(#deviceIp, or: $value.deviceIp));

  @override
  PhotosSubmitResponseDataModelCopyWith<$R2, PhotosSubmitResponseDataModel,
      $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PhotosSubmitResponseDataModelCopyWithImpl($value, $cast, t);
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'submitted_photo_model.dart';

class SubmittedPhotoModelMapper extends ClassMapperBase<SubmittedPhotoModel> {
  SubmittedPhotoModelMapper._();

  static SubmittedPhotoModelMapper? _instance;
  static SubmittedPhotoModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = SubmittedPhotoModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'SubmittedPhotoModel';

  static String _$photoId(SubmittedPhotoModel v) => v.photoId;
  static const Field<SubmittedPhotoModel, String> _f$photoId =
      Field('photoId', _$photoId, key: 'photo_id');
  static String _$photoUrl(SubmittedPhotoModel v) => v.photoUrl;
  static const Field<SubmittedPhotoModel, String> _f$photoUrl =
      Field('photoUrl', _$photoUrl, key: 'photo_url');
  static String _$transactionId(SubmittedPhotoModel v) => v.transactionId;
  static const Field<SubmittedPhotoModel, String> _f$transactionId =
      Field('transactionId', _$transactionId, key: 'transaction_id');
  static String _$deviceIp(SubmittedPhotoModel v) => v.deviceIp;
  static const Field<SubmittedPhotoModel, String> _f$deviceIp =
      Field('deviceIp', _$deviceIp, key: 'device_ip');

  @override
  final MappableFields<SubmittedPhotoModel> fields = const {
    #photoId: _f$photoId,
    #photoUrl: _f$photoUrl,
    #transactionId: _f$transactionId,
    #deviceIp: _f$deviceIp,
  };

  static SubmittedPhotoModel _instantiate(DecodingData data) {
    return SubmittedPhotoModel(
        photoId: data.dec(_f$photoId),
        photoUrl: data.dec(_f$photoUrl),
        transactionId: data.dec(_f$transactionId),
        deviceIp: data.dec(_f$deviceIp));
  }

  @override
  final Function instantiate = _instantiate;

  static SubmittedPhotoModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<SubmittedPhotoModel>(map);
  }

  static SubmittedPhotoModel fromJson(String json) {
    return ensureInitialized().decodeJson<SubmittedPhotoModel>(json);
  }
}

mixin SubmittedPhotoModelMappable {
  String toJson() {
    return SubmittedPhotoModelMapper.ensureInitialized()
        .encodeJson<SubmittedPhotoModel>(this as SubmittedPhotoModel);
  }

  Map<String, dynamic> toMap() {
    return SubmittedPhotoModelMapper.ensureInitialized()
        .encodeMap<SubmittedPhotoModel>(this as SubmittedPhotoModel);
  }

  SubmittedPhotoModelCopyWith<SubmittedPhotoModel, SubmittedPhotoModel,
          SubmittedPhotoModel>
      get copyWith => _SubmittedPhotoModelCopyWithImpl(
          this as SubmittedPhotoModel, $identity, $identity);
  @override
  String toString() {
    return SubmittedPhotoModelMapper.ensureInitialized()
        .stringifyValue(this as SubmittedPhotoModel);
  }

  @override
  bool operator ==(Object other) {
    return SubmittedPhotoModelMapper.ensureInitialized()
        .equalsValue(this as SubmittedPhotoModel, other);
  }

  @override
  int get hashCode {
    return SubmittedPhotoModelMapper.ensureInitialized()
        .hashValue(this as SubmittedPhotoModel);
  }
}

extension SubmittedPhotoModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, SubmittedPhotoModel, $Out> {
  SubmittedPhotoModelCopyWith<$R, SubmittedPhotoModel, $Out>
      get $asSubmittedPhotoModel =>
          $base.as((v, t, t2) => _SubmittedPhotoModelCopyWithImpl(v, t, t2));
}

abstract class SubmittedPhotoModelCopyWith<$R, $In extends SubmittedPhotoModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  $R call(
      {String? photoId,
      String? photoUrl,
      String? transactionId,
      String? deviceIp});
  SubmittedPhotoModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _SubmittedPhotoModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, SubmittedPhotoModel, $Out>
    implements SubmittedPhotoModelCopyWith<$R, SubmittedPhotoModel, $Out> {
  _SubmittedPhotoModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<SubmittedPhotoModel> $mapper =
      SubmittedPhotoModelMapper.ensureInitialized();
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
  SubmittedPhotoModel $make(CopyWithData data) => SubmittedPhotoModel(
      photoId: data.get(#photoId, or: $value.photoId),
      photoUrl: data.get(#photoUrl, or: $value.photoUrl),
      transactionId: data.get(#transactionId, or: $value.transactionId),
      deviceIp: data.get(#deviceIp, or: $value.deviceIp));

  @override
  SubmittedPhotoModelCopyWith<$R2, SubmittedPhotoModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _SubmittedPhotoModelCopyWithImpl($value, $cast, t);
}

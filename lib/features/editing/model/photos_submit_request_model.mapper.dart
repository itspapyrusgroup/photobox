// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'photos_submit_request_model.dart';

class PhotosSubmitRequestModelMapper
    extends ClassMapperBase<PhotosSubmitRequestModel> {
  PhotosSubmitRequestModelMapper._();

  static PhotosSubmitRequestModelMapper? _instance;
  static PhotosSubmitRequestModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = PhotosSubmitRequestModelMapper._());
      PhotoModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PhotosSubmitRequestModel';

  static String _$transactionId(PhotosSubmitRequestModel v) => v.transactionId;
  static const Field<PhotosSubmitRequestModel, String> _f$transactionId =
      Field('transactionId', _$transactionId, key: 'transaction_id');
  static List<PhotoModel> _$photos(PhotosSubmitRequestModel v) => v.photos;
  static const Field<PhotosSubmitRequestModel, List<PhotoModel>> _f$photos =
      Field('photos', _$photos);

  @override
  final MappableFields<PhotosSubmitRequestModel> fields = const {
    #transactionId: _f$transactionId,
    #photos: _f$photos,
  };

  static PhotosSubmitRequestModel _instantiate(DecodingData data) {
    return PhotosSubmitRequestModel(
        transactionId: data.dec(_f$transactionId), photos: data.dec(_f$photos));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotosSubmitRequestModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PhotosSubmitRequestModel>(map);
  }

  static PhotosSubmitRequestModel fromJson(String json) {
    return ensureInitialized().decodeJson<PhotosSubmitRequestModel>(json);
  }
}

mixin PhotosSubmitRequestModelMappable {
  String toJson() {
    return PhotosSubmitRequestModelMapper.ensureInitialized()
        .encodeJson<PhotosSubmitRequestModel>(this as PhotosSubmitRequestModel);
  }

  Map<String, dynamic> toMap() {
    return PhotosSubmitRequestModelMapper.ensureInitialized()
        .encodeMap<PhotosSubmitRequestModel>(this as PhotosSubmitRequestModel);
  }

  PhotosSubmitRequestModelCopyWith<PhotosSubmitRequestModel,
          PhotosSubmitRequestModel, PhotosSubmitRequestModel>
      get copyWith => _PhotosSubmitRequestModelCopyWithImpl(
          this as PhotosSubmitRequestModel, $identity, $identity);
  @override
  String toString() {
    return PhotosSubmitRequestModelMapper.ensureInitialized()
        .stringifyValue(this as PhotosSubmitRequestModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotosSubmitRequestModelMapper.ensureInitialized()
        .equalsValue(this as PhotosSubmitRequestModel, other);
  }

  @override
  int get hashCode {
    return PhotosSubmitRequestModelMapper.ensureInitialized()
        .hashValue(this as PhotosSubmitRequestModel);
  }
}

extension PhotosSubmitRequestModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotosSubmitRequestModel, $Out> {
  PhotosSubmitRequestModelCopyWith<$R, PhotosSubmitRequestModel, $Out>
      get $asPhotosSubmitRequestModel => $base
          .as((v, t, t2) => _PhotosSubmitRequestModelCopyWithImpl(v, t, t2));
}

abstract class PhotosSubmitRequestModelCopyWith<
    $R,
    $In extends PhotosSubmitRequestModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, PhotoModel, PhotoModelCopyWith<$R, PhotoModel, PhotoModel>>
      get photos;
  $R call({String? transactionId, List<PhotoModel>? photos});
  PhotosSubmitRequestModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PhotosSubmitRequestModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotosSubmitRequestModel, $Out>
    implements
        PhotosSubmitRequestModelCopyWith<$R, PhotosSubmitRequestModel, $Out> {
  _PhotosSubmitRequestModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotosSubmitRequestModel> $mapper =
      PhotosSubmitRequestModelMapper.ensureInitialized();
  @override
  ListCopyWith<$R, PhotoModel, PhotoModelCopyWith<$R, PhotoModel, PhotoModel>>
      get photos => ListCopyWith($value.photos, (v, t) => v.copyWith.$chain(t),
          (v) => call(photos: v));
  @override
  $R call({String? transactionId, List<PhotoModel>? photos}) =>
      $apply(FieldCopyWithData({
        if (transactionId != null) #transactionId: transactionId,
        if (photos != null) #photos: photos
      }));
  @override
  PhotosSubmitRequestModel $make(CopyWithData data) => PhotosSubmitRequestModel(
      transactionId: data.get(#transactionId, or: $value.transactionId),
      photos: data.get(#photos, or: $value.photos));

  @override
  PhotosSubmitRequestModelCopyWith<$R2, PhotosSubmitRequestModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _PhotosSubmitRequestModelCopyWithImpl($value, $cast, t);
}

class PhotoModelMapper extends ClassMapperBase<PhotoModel> {
  PhotoModelMapper._();

  static PhotoModelMapper? _instance;
  static PhotoModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = PhotoModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'PhotoModel';

  static String _$photoUrl(PhotoModel v) => v.photoUrl;
  static const Field<PhotoModel, String> _f$photoUrl =
      Field('photoUrl', _$photoUrl, key: 'photo_url');
  static bool _$isSelected(PhotoModel v) => v.isSelected;
  static const Field<PhotoModel, bool> _f$isSelected =
      Field('isSelected', _$isSelected, key: 'is_selected');
  static bool _$isEdited(PhotoModel v) => v.isEdited;
  static const Field<PhotoModel, bool> _f$isEdited =
      Field('isEdited', _$isEdited, key: 'is_edited');
  static bool _$isUploaded(PhotoModel v) => v.isUploaded;
  static const Field<PhotoModel, bool> _f$isUploaded = Field(
      'isUploaded', _$isUploaded,
      key: 'is_uploaded', opt: true, def: false);

  @override
  final MappableFields<PhotoModel> fields = const {
    #photoUrl: _f$photoUrl,
    #isSelected: _f$isSelected,
    #isEdited: _f$isEdited,
    #isUploaded: _f$isUploaded,
  };

  static PhotoModel _instantiate(DecodingData data) {
    return PhotoModel(
        photoUrl: data.dec(_f$photoUrl),
        isSelected: data.dec(_f$isSelected),
        isEdited: data.dec(_f$isEdited),
        isUploaded: data.dec(_f$isUploaded));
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
      {String? photoUrl, bool? isSelected, bool? isEdited, bool? isUploaded});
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
          {String? photoUrl,
          bool? isSelected,
          bool? isEdited,
          bool? isUploaded}) =>
      $apply(FieldCopyWithData({
        if (photoUrl != null) #photoUrl: photoUrl,
        if (isSelected != null) #isSelected: isSelected,
        if (isEdited != null) #isEdited: isEdited,
        if (isUploaded != null) #isUploaded: isUploaded
      }));
  @override
  PhotoModel $make(CopyWithData data) => PhotoModel(
      photoUrl: data.get(#photoUrl, or: $value.photoUrl),
      isSelected: data.get(#isSelected, or: $value.isSelected),
      isEdited: data.get(#isEdited, or: $value.isEdited),
      isUploaded: data.get(#isUploaded, or: $value.isUploaded));

  @override
  PhotoModelCopyWith<$R2, PhotoModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PhotoModelCopyWithImpl($value, $cast, t);
}

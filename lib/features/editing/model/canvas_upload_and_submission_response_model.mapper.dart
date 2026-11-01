// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'canvas_upload_and_submission_response_model.dart';

class CanvasUploadAndSubmissionResponseModelMapper
    extends ClassMapperBase<CanvasUploadAndSubmissionResponseModel> {
  CanvasUploadAndSubmissionResponseModelMapper._();

  static CanvasUploadAndSubmissionResponseModelMapper? _instance;
  static CanvasUploadAndSubmissionResponseModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = CanvasUploadAndSubmissionResponseModelMapper._());
      PhotoPathModelMapper.ensureInitialized();
      SubmittedPhotoModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'CanvasUploadAndSubmissionResponseModel';

  static List<Either<Failure, PhotoPathModel>> _$upload(
          CanvasUploadAndSubmissionResponseModel v) =>
      v.upload;
  static const Field<CanvasUploadAndSubmissionResponseModel,
          List<Either<Failure, PhotoPathModel>>> _f$upload =
      Field('upload', _$upload);
  static Either<Failure, List<SubmittedPhotoModel>> _$submission(
          CanvasUploadAndSubmissionResponseModel v) =>
      v.submission;
  static const Field<CanvasUploadAndSubmissionResponseModel,
          Either<Failure, List<SubmittedPhotoModel>>> _f$submission =
      Field('submission', _$submission);

  @override
  final MappableFields<CanvasUploadAndSubmissionResponseModel> fields = const {
    #upload: _f$upload,
    #submission: _f$submission,
  };

  static CanvasUploadAndSubmissionResponseModel _instantiate(
      DecodingData data) {
    return CanvasUploadAndSubmissionResponseModel(
        upload: data.dec(_f$upload), submission: data.dec(_f$submission));
  }

  @override
  final Function instantiate = _instantiate;

  static CanvasUploadAndSubmissionResponseModel fromMap(
      Map<String, dynamic> map) {
    return ensureInitialized()
        .decodeMap<CanvasUploadAndSubmissionResponseModel>(map);
  }

  static CanvasUploadAndSubmissionResponseModel fromJson(String json) {
    return ensureInitialized()
        .decodeJson<CanvasUploadAndSubmissionResponseModel>(json);
  }
}

mixin CanvasUploadAndSubmissionResponseModelMappable {
  String toJson() {
    return CanvasUploadAndSubmissionResponseModelMapper.ensureInitialized()
        .encodeJson<CanvasUploadAndSubmissionResponseModel>(
            this as CanvasUploadAndSubmissionResponseModel);
  }

  Map<String, dynamic> toMap() {
    return CanvasUploadAndSubmissionResponseModelMapper.ensureInitialized()
        .encodeMap<CanvasUploadAndSubmissionResponseModel>(
            this as CanvasUploadAndSubmissionResponseModel);
  }

  CanvasUploadAndSubmissionResponseModelCopyWith<
          CanvasUploadAndSubmissionResponseModel,
          CanvasUploadAndSubmissionResponseModel,
          CanvasUploadAndSubmissionResponseModel>
      get copyWith => _CanvasUploadAndSubmissionResponseModelCopyWithImpl(
          this as CanvasUploadAndSubmissionResponseModel, $identity, $identity);
  @override
  String toString() {
    return CanvasUploadAndSubmissionResponseModelMapper.ensureInitialized()
        .stringifyValue(this as CanvasUploadAndSubmissionResponseModel);
  }

  @override
  bool operator ==(Object other) {
    return CanvasUploadAndSubmissionResponseModelMapper.ensureInitialized()
        .equalsValue(this as CanvasUploadAndSubmissionResponseModel, other);
  }

  @override
  int get hashCode {
    return CanvasUploadAndSubmissionResponseModelMapper.ensureInitialized()
        .hashValue(this as CanvasUploadAndSubmissionResponseModel);
  }
}

extension CanvasUploadAndSubmissionResponseModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CanvasUploadAndSubmissionResponseModel, $Out> {
  CanvasUploadAndSubmissionResponseModelCopyWith<$R,
          CanvasUploadAndSubmissionResponseModel, $Out>
      get $asCanvasUploadAndSubmissionResponseModel => $base.as((v, t, t2) =>
          _CanvasUploadAndSubmissionResponseModelCopyWithImpl(v, t, t2));
}

abstract class CanvasUploadAndSubmissionResponseModelCopyWith<
    $R,
    $In extends CanvasUploadAndSubmissionResponseModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<
      $R,
      Either<Failure, PhotoPathModel>,
      ObjectCopyWith<$R, Either<Failure, PhotoPathModel>,
          Either<Failure, PhotoPathModel>>> get upload;
  $R call(
      {List<Either<Failure, PhotoPathModel>>? upload,
      Either<Failure, List<SubmittedPhotoModel>>? submission});
  CanvasUploadAndSubmissionResponseModelCopyWith<$R2, $In, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _CanvasUploadAndSubmissionResponseModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CanvasUploadAndSubmissionResponseModel, $Out>
    implements
        CanvasUploadAndSubmissionResponseModelCopyWith<$R,
            CanvasUploadAndSubmissionResponseModel, $Out> {
  _CanvasUploadAndSubmissionResponseModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CanvasUploadAndSubmissionResponseModel> $mapper =
      CanvasUploadAndSubmissionResponseModelMapper.ensureInitialized();
  @override
  ListCopyWith<
      $R,
      Either<Failure, PhotoPathModel>,
      ObjectCopyWith<$R, Either<Failure, PhotoPathModel>,
          Either<Failure, PhotoPathModel>>> get upload => ListCopyWith(
      $value.upload,
      (v, t) => ObjectCopyWith(v, $identity, t),
      (v) => call(upload: v));
  @override
  $R call(
          {List<Either<Failure, PhotoPathModel>>? upload,
          Either<Failure, List<SubmittedPhotoModel>>? submission}) =>
      $apply(FieldCopyWithData({
        if (upload != null) #upload: upload,
        if (submission != null) #submission: submission
      }));
  @override
  CanvasUploadAndSubmissionResponseModel $make(CopyWithData data) =>
      CanvasUploadAndSubmissionResponseModel(
          upload: data.get(#upload, or: $value.upload),
          submission: data.get(#submission, or: $value.submission));

  @override
  CanvasUploadAndSubmissionResponseModelCopyWith<$R2,
      CanvasUploadAndSubmissionResponseModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _CanvasUploadAndSubmissionResponseModelCopyWithImpl($value, $cast, t);
}

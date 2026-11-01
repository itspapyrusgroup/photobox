// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'photos_capture_viewmodel_state_model.dart';

class PhotosCaptureViewmodelStateModelMapper
    extends ClassMapperBase<PhotosCaptureViewmodelStateModel> {
  PhotosCaptureViewmodelStateModelMapper._();

  static PhotosCaptureViewmodelStateModelMapper? _instance;
  static PhotosCaptureViewmodelStateModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = PhotosCaptureViewmodelStateModelMapper._());
      TransactionModelMapper.ensureInitialized();
      PhotoPathModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PhotosCaptureViewmodelStateModel';

  static TransactionModel _$transaction(PhotosCaptureViewmodelStateModel v) =>
      v.transaction;
  static const Field<PhotosCaptureViewmodelStateModel, TransactionModel>
      _f$transaction = Field('transaction', _$transaction);
  static CameraController? _$camController(
          PhotosCaptureViewmodelStateModel v) =>
      v.camController;
  static const Field<PhotosCaptureViewmodelStateModel, CameraController>
      _f$camController = Field('camController', _$camController, opt: true);
  static int _$sessionTimerSeconds(PhotosCaptureViewmodelStateModel v) =>
      v.sessionTimerSeconds;
  static const Field<PhotosCaptureViewmodelStateModel, int>
      _f$sessionTimerSeconds =
      Field('sessionTimerSeconds', _$sessionTimerSeconds);
  static int _$captureTimerSeconds(PhotosCaptureViewmodelStateModel v) =>
      v.captureTimerSeconds;
  static const Field<PhotosCaptureViewmodelStateModel, int>
      _f$captureTimerSeconds =
      Field('captureTimerSeconds', _$captureTimerSeconds);
  static int _$previewTimerSeconds(PhotosCaptureViewmodelStateModel v) =>
      v.previewTimerSeconds;
  static const Field<PhotosCaptureViewmodelStateModel, int>
      _f$previewTimerSeconds =
      Field('previewTimerSeconds', _$previewTimerSeconds);
  static int? _$photosQuota(PhotosCaptureViewmodelStateModel v) =>
      v.photosQuota;
  static const Field<PhotosCaptureViewmodelStateModel, int> _f$photosQuota =
      Field('photosQuota', _$photosQuota, opt: true);
  static List<PhotoPathModel> _$capturedPhotoPaths(
          PhotosCaptureViewmodelStateModel v) =>
      v.capturedPhotoPaths;
  static const Field<PhotosCaptureViewmodelStateModel, List<PhotoPathModel>>
      _f$capturedPhotoPaths = Field('capturedPhotoPaths', _$capturedPhotoPaths);
  static int _$remainingSessionSeconds(PhotosCaptureViewmodelStateModel v) =>
      v.remainingSessionSeconds;
  static const Field<PhotosCaptureViewmodelStateModel, int>
      _f$remainingSessionSeconds =
      Field('remainingSessionSeconds', _$remainingSessionSeconds);
  static int _$remainingCaptureSeconds(PhotosCaptureViewmodelStateModel v) =>
      v.remainingCaptureSeconds;
  static const Field<PhotosCaptureViewmodelStateModel, int>
      _f$remainingCaptureSeconds =
      Field('remainingCaptureSeconds', _$remainingCaptureSeconds);
  static int _$remainingPreviewSeconds(PhotosCaptureViewmodelStateModel v) =>
      v.remainingPreviewSeconds;
  static const Field<PhotosCaptureViewmodelStateModel, int>
      _f$remainingPreviewSeconds =
      Field('remainingPreviewSeconds', _$remainingPreviewSeconds);
  static int _$remainingRetake(PhotosCaptureViewmodelStateModel v) =>
      v.remainingRetake;
  static const Field<PhotosCaptureViewmodelStateModel, int> _f$remainingRetake =
      Field('remainingRetake', _$remainingRetake);
  static bool _$continuousCapturing(PhotosCaptureViewmodelStateModel v) =>
      v.continuousCapturing;
  static const Field<PhotosCaptureViewmodelStateModel, bool>
      _f$continuousCapturing =
      Field('continuousCapturing', _$continuousCapturing);
  static bool _$isCapturing(PhotosCaptureViewmodelStateModel v) =>
      v.isCapturing;
  static const Field<PhotosCaptureViewmodelStateModel, bool> _f$isCapturing =
      Field('isCapturing', _$isCapturing);

  @override
  final MappableFields<PhotosCaptureViewmodelStateModel> fields = const {
    #transaction: _f$transaction,
    #camController: _f$camController,
    #sessionTimerSeconds: _f$sessionTimerSeconds,
    #captureTimerSeconds: _f$captureTimerSeconds,
    #previewTimerSeconds: _f$previewTimerSeconds,
    #photosQuota: _f$photosQuota,
    #capturedPhotoPaths: _f$capturedPhotoPaths,
    #remainingSessionSeconds: _f$remainingSessionSeconds,
    #remainingCaptureSeconds: _f$remainingCaptureSeconds,
    #remainingPreviewSeconds: _f$remainingPreviewSeconds,
    #remainingRetake: _f$remainingRetake,
    #continuousCapturing: _f$continuousCapturing,
    #isCapturing: _f$isCapturing,
  };

  static PhotosCaptureViewmodelStateModel _instantiate(DecodingData data) {
    return PhotosCaptureViewmodelStateModel(
        transaction: data.dec(_f$transaction),
        camController: data.dec(_f$camController),
        sessionTimerSeconds: data.dec(_f$sessionTimerSeconds),
        captureTimerSeconds: data.dec(_f$captureTimerSeconds),
        previewTimerSeconds: data.dec(_f$previewTimerSeconds),
        photosQuota: data.dec(_f$photosQuota),
        capturedPhotoPaths: data.dec(_f$capturedPhotoPaths),
        remainingSessionSeconds: data.dec(_f$remainingSessionSeconds),
        remainingCaptureSeconds: data.dec(_f$remainingCaptureSeconds),
        remainingPreviewSeconds: data.dec(_f$remainingPreviewSeconds),
        remainingRetake: data.dec(_f$remainingRetake),
        continuousCapturing: data.dec(_f$continuousCapturing),
        isCapturing: data.dec(_f$isCapturing));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotosCaptureViewmodelStateModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PhotosCaptureViewmodelStateModel>(map);
  }

  static PhotosCaptureViewmodelStateModel fromJson(String json) {
    return ensureInitialized()
        .decodeJson<PhotosCaptureViewmodelStateModel>(json);
  }
}

mixin PhotosCaptureViewmodelStateModelMappable {
  String toJson() {
    return PhotosCaptureViewmodelStateModelMapper.ensureInitialized()
        .encodeJson<PhotosCaptureViewmodelStateModel>(
            this as PhotosCaptureViewmodelStateModel);
  }

  Map<String, dynamic> toMap() {
    return PhotosCaptureViewmodelStateModelMapper.ensureInitialized()
        .encodeMap<PhotosCaptureViewmodelStateModel>(
            this as PhotosCaptureViewmodelStateModel);
  }

  PhotosCaptureViewmodelStateModelCopyWith<PhotosCaptureViewmodelStateModel,
          PhotosCaptureViewmodelStateModel, PhotosCaptureViewmodelStateModel>
      get copyWith => _PhotosCaptureViewmodelStateModelCopyWithImpl(
          this as PhotosCaptureViewmodelStateModel, $identity, $identity);
  @override
  String toString() {
    return PhotosCaptureViewmodelStateModelMapper.ensureInitialized()
        .stringifyValue(this as PhotosCaptureViewmodelStateModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotosCaptureViewmodelStateModelMapper.ensureInitialized()
        .equalsValue(this as PhotosCaptureViewmodelStateModel, other);
  }

  @override
  int get hashCode {
    return PhotosCaptureViewmodelStateModelMapper.ensureInitialized()
        .hashValue(this as PhotosCaptureViewmodelStateModel);
  }
}

extension PhotosCaptureViewmodelStateModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotosCaptureViewmodelStateModel, $Out> {
  PhotosCaptureViewmodelStateModelCopyWith<$R, PhotosCaptureViewmodelStateModel,
          $Out>
      get $asPhotosCaptureViewmodelStateModel => $base.as((v, t, t2) =>
          _PhotosCaptureViewmodelStateModelCopyWithImpl(v, t, t2));
}

abstract class PhotosCaptureViewmodelStateModelCopyWith<
    $R,
    $In extends PhotosCaptureViewmodelStateModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  TransactionModelCopyWith<$R, TransactionModel, TransactionModel>
      get transaction;
  ListCopyWith<$R, PhotoPathModel,
          PhotoPathModelCopyWith<$R, PhotoPathModel, PhotoPathModel>>
      get capturedPhotoPaths;
  $R call(
      {TransactionModel? transaction,
      CameraController? camController,
      int? sessionTimerSeconds,
      int? captureTimerSeconds,
      int? previewTimerSeconds,
      int? photosQuota,
      List<PhotoPathModel>? capturedPhotoPaths,
      int? remainingSessionSeconds,
      int? remainingCaptureSeconds,
      int? remainingPreviewSeconds,
      int? remainingRetake,
      bool? continuousCapturing,
      bool? isCapturing});
  PhotosCaptureViewmodelStateModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PhotosCaptureViewmodelStateModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotosCaptureViewmodelStateModel, $Out>
    implements
        PhotosCaptureViewmodelStateModelCopyWith<$R,
            PhotosCaptureViewmodelStateModel, $Out> {
  _PhotosCaptureViewmodelStateModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotosCaptureViewmodelStateModel> $mapper =
      PhotosCaptureViewmodelStateModelMapper.ensureInitialized();
  @override
  TransactionModelCopyWith<$R, TransactionModel, TransactionModel>
      get transaction =>
          $value.transaction.copyWith.$chain((v) => call(transaction: v));
  @override
  ListCopyWith<$R, PhotoPathModel,
          PhotoPathModelCopyWith<$R, PhotoPathModel, PhotoPathModel>>
      get capturedPhotoPaths => ListCopyWith($value.capturedPhotoPaths,
          (v, t) => v.copyWith.$chain(t), (v) => call(capturedPhotoPaths: v));
  @override
  $R call(
          {TransactionModel? transaction,
          Object? camController = $none,
          int? sessionTimerSeconds,
          int? captureTimerSeconds,
          int? previewTimerSeconds,
          Object? photosQuota = $none,
          List<PhotoPathModel>? capturedPhotoPaths,
          int? remainingSessionSeconds,
          int? remainingCaptureSeconds,
          int? remainingPreviewSeconds,
          int? remainingRetake,
          bool? continuousCapturing,
          bool? isCapturing}) =>
      $apply(FieldCopyWithData({
        if (transaction != null) #transaction: transaction,
        if (camController != $none) #camController: camController,
        if (sessionTimerSeconds != null)
          #sessionTimerSeconds: sessionTimerSeconds,
        if (captureTimerSeconds != null)
          #captureTimerSeconds: captureTimerSeconds,
        if (previewTimerSeconds != null)
          #previewTimerSeconds: previewTimerSeconds,
        if (photosQuota != $none) #photosQuota: photosQuota,
        if (capturedPhotoPaths != null) #capturedPhotoPaths: capturedPhotoPaths,
        if (remainingSessionSeconds != null)
          #remainingSessionSeconds: remainingSessionSeconds,
        if (remainingCaptureSeconds != null)
          #remainingCaptureSeconds: remainingCaptureSeconds,
        if (remainingPreviewSeconds != null)
          #remainingPreviewSeconds: remainingPreviewSeconds,
        if (remainingRetake != null) #remainingRetake: remainingRetake,
        if (continuousCapturing != null)
          #continuousCapturing: continuousCapturing,
        if (isCapturing != null) #isCapturing: isCapturing
      }));
  @override
  PhotosCaptureViewmodelStateModel $make(CopyWithData data) =>
      PhotosCaptureViewmodelStateModel(
          transaction: data.get(#transaction, or: $value.transaction),
          camController: data.get(#camController, or: $value.camController),
          sessionTimerSeconds:
              data.get(#sessionTimerSeconds, or: $value.sessionTimerSeconds),
          captureTimerSeconds:
              data.get(#captureTimerSeconds, or: $value.captureTimerSeconds),
          previewTimerSeconds:
              data.get(#previewTimerSeconds, or: $value.previewTimerSeconds),
          photosQuota: data.get(#photosQuota, or: $value.photosQuota),
          capturedPhotoPaths:
              data.get(#capturedPhotoPaths, or: $value.capturedPhotoPaths),
          remainingSessionSeconds: data.get(#remainingSessionSeconds,
              or: $value.remainingSessionSeconds),
          remainingCaptureSeconds: data.get(#remainingCaptureSeconds,
              or: $value.remainingCaptureSeconds),
          remainingPreviewSeconds: data.get(#remainingPreviewSeconds,
              or: $value.remainingPreviewSeconds),
          remainingRetake:
              data.get(#remainingRetake, or: $value.remainingRetake),
          continuousCapturing:
              data.get(#continuousCapturing, or: $value.continuousCapturing),
          isCapturing: data.get(#isCapturing, or: $value.isCapturing));

  @override
  PhotosCaptureViewmodelStateModelCopyWith<$R2,
      PhotosCaptureViewmodelStateModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PhotosCaptureViewmodelStateModelCopyWithImpl($value, $cast, t);
}

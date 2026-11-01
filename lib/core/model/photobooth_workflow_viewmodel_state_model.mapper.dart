// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'photobooth_workflow_viewmodel_state_model.dart';

class PhotoboothWorkflowViewmodelStateModelMapper
    extends ClassMapperBase<PhotoboothWorkflowViewmodelStateModel> {
  PhotoboothWorkflowViewmodelStateModelMapper._();

  static PhotoboothWorkflowViewmodelStateModelMapper? _instance;
  static PhotoboothWorkflowViewmodelStateModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = PhotoboothWorkflowViewmodelStateModelMapper._());
      TransactionModelMapper.ensureInitialized();
      PhotoFileModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PhotoboothWorkflowViewmodelStateModel';

  static TransactionModel _$transaction(
          PhotoboothWorkflowViewmodelStateModel v) =>
      v.transaction;
  static const Field<PhotoboothWorkflowViewmodelStateModel, TransactionModel>
      _f$transaction = Field('transaction', _$transaction);
  static List<PhotoFileModel> _$capturedPhoto(
          PhotoboothWorkflowViewmodelStateModel v) =>
      v.capturedPhoto;
  static const Field<PhotoboothWorkflowViewmodelStateModel,
          List<PhotoFileModel>> _f$capturedPhoto =
      Field('capturedPhoto', _$capturedPhoto);

  @override
  final MappableFields<PhotoboothWorkflowViewmodelStateModel> fields = const {
    #transaction: _f$transaction,
    #capturedPhoto: _f$capturedPhoto,
  };

  static PhotoboothWorkflowViewmodelStateModel _instantiate(DecodingData data) {
    return PhotoboothWorkflowViewmodelStateModel(
        transaction: data.dec(_f$transaction),
        capturedPhoto: data.dec(_f$capturedPhoto));
  }

  @override
  final Function instantiate = _instantiate;

  static PhotoboothWorkflowViewmodelStateModel fromMap(
      Map<String, dynamic> map) {
    return ensureInitialized()
        .decodeMap<PhotoboothWorkflowViewmodelStateModel>(map);
  }

  static PhotoboothWorkflowViewmodelStateModel fromJson(String json) {
    return ensureInitialized()
        .decodeJson<PhotoboothWorkflowViewmodelStateModel>(json);
  }
}

mixin PhotoboothWorkflowViewmodelStateModelMappable {
  String toJson() {
    return PhotoboothWorkflowViewmodelStateModelMapper.ensureInitialized()
        .encodeJson<PhotoboothWorkflowViewmodelStateModel>(
            this as PhotoboothWorkflowViewmodelStateModel);
  }

  Map<String, dynamic> toMap() {
    return PhotoboothWorkflowViewmodelStateModelMapper.ensureInitialized()
        .encodeMap<PhotoboothWorkflowViewmodelStateModel>(
            this as PhotoboothWorkflowViewmodelStateModel);
  }

  PhotoboothWorkflowViewmodelStateModelCopyWith<
          PhotoboothWorkflowViewmodelStateModel,
          PhotoboothWorkflowViewmodelStateModel,
          PhotoboothWorkflowViewmodelStateModel>
      get copyWith => _PhotoboothWorkflowViewmodelStateModelCopyWithImpl(
          this as PhotoboothWorkflowViewmodelStateModel, $identity, $identity);
  @override
  String toString() {
    return PhotoboothWorkflowViewmodelStateModelMapper.ensureInitialized()
        .stringifyValue(this as PhotoboothWorkflowViewmodelStateModel);
  }

  @override
  bool operator ==(Object other) {
    return PhotoboothWorkflowViewmodelStateModelMapper.ensureInitialized()
        .equalsValue(this as PhotoboothWorkflowViewmodelStateModel, other);
  }

  @override
  int get hashCode {
    return PhotoboothWorkflowViewmodelStateModelMapper.ensureInitialized()
        .hashValue(this as PhotoboothWorkflowViewmodelStateModel);
  }
}

extension PhotoboothWorkflowViewmodelStateModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PhotoboothWorkflowViewmodelStateModel, $Out> {
  PhotoboothWorkflowViewmodelStateModelCopyWith<$R,
          PhotoboothWorkflowViewmodelStateModel, $Out>
      get $asPhotoboothWorkflowViewmodelStateModel => $base.as((v, t, t2) =>
          _PhotoboothWorkflowViewmodelStateModelCopyWithImpl(v, t, t2));
}

abstract class PhotoboothWorkflowViewmodelStateModelCopyWith<
    $R,
    $In extends PhotoboothWorkflowViewmodelStateModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  TransactionModelCopyWith<$R, TransactionModel, TransactionModel>
      get transaction;
  ListCopyWith<$R, PhotoFileModel,
          PhotoFileModelCopyWith<$R, PhotoFileModel, PhotoFileModel>>
      get capturedPhoto;
  $R call({TransactionModel? transaction, List<PhotoFileModel>? capturedPhoto});
  PhotoboothWorkflowViewmodelStateModelCopyWith<$R2, $In, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _PhotoboothWorkflowViewmodelStateModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PhotoboothWorkflowViewmodelStateModel, $Out>
    implements
        PhotoboothWorkflowViewmodelStateModelCopyWith<$R,
            PhotoboothWorkflowViewmodelStateModel, $Out> {
  _PhotoboothWorkflowViewmodelStateModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PhotoboothWorkflowViewmodelStateModel> $mapper =
      PhotoboothWorkflowViewmodelStateModelMapper.ensureInitialized();
  @override
  TransactionModelCopyWith<$R, TransactionModel, TransactionModel>
      get transaction =>
          $value.transaction.copyWith.$chain((v) => call(transaction: v));
  @override
  ListCopyWith<$R, PhotoFileModel,
          PhotoFileModelCopyWith<$R, PhotoFileModel, PhotoFileModel>>
      get capturedPhoto => ListCopyWith($value.capturedPhoto,
          (v, t) => v.copyWith.$chain(t), (v) => call(capturedPhoto: v));
  @override
  $R call(
          {TransactionModel? transaction,
          List<PhotoFileModel>? capturedPhoto}) =>
      $apply(FieldCopyWithData({
        if (transaction != null) #transaction: transaction,
        if (capturedPhoto != null) #capturedPhoto: capturedPhoto
      }));
  @override
  PhotoboothWorkflowViewmodelStateModel $make(CopyWithData data) =>
      PhotoboothWorkflowViewmodelStateModel(
          transaction: data.get(#transaction, or: $value.transaction),
          capturedPhoto: data.get(#capturedPhoto, or: $value.capturedPhoto));

  @override
  PhotoboothWorkflowViewmodelStateModelCopyWith<$R2,
      PhotoboothWorkflowViewmodelStateModel, $Out2> $chain<$R2, $Out2>(
          Then<$Out2, $R2> t) =>
      _PhotoboothWorkflowViewmodelStateModelCopyWithImpl($value, $cast, t);
}

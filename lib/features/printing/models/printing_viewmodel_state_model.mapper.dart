// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'printing_viewmodel_state_model.dart';

class PrintingViewmodelStateModelMapper
    extends ClassMapperBase<PrintingViewmodelStateModel> {
  PrintingViewmodelStateModelMapper._();

  static PrintingViewmodelStateModelMapper? _instance;
  static PrintingViewmodelStateModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals
          .use(_instance = PrintingViewmodelStateModelMapper._());
      TransactionModelMapper.ensureInitialized();
      PhotosSubmitResponseDataModelMapper.ensureInitialized();
      PhotosPrintRequestModelMapper.ensureInitialized();
      PhotosPrintRequestPhotoModelMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PrintingViewmodelStateModel';

  static TransactionModel _$transaction(PrintingViewmodelStateModel v) =>
      v.transaction;
  static const Field<PrintingViewmodelStateModel, TransactionModel>
      _f$transaction = Field('transaction', _$transaction);
  static List<PhotosSubmitResponseDataModel> _$photoSubmissionResponse(
          PrintingViewmodelStateModel v) =>
      v.photoSubmissionResponse;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosSubmitResponseDataModel>> _f$photoSubmissionResponse =
      Field('photoSubmissionResponse', _$photoSubmissionResponse,
          key: 'photo_submission_response');
  static PhotosPrintRequestModel _$photosPrintRequest(
          PrintingViewmodelStateModel v) =>
      v.photosPrintRequest;
  static const Field<PrintingViewmodelStateModel, PhotosPrintRequestModel>
      _f$photosPrintRequest = Field('photosPrintRequest', _$photosPrintRequest,
          key: 'photos_print_request');
  static List<PhotosPrintRequestPhotoModel> _$allDefaultPhotoPaperPrints(
          PrintingViewmodelStateModel v) =>
      v.allDefaultPhotoPaperPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>> _f$allDefaultPhotoPaperPrints =
      Field('allDefaultPhotoPaperPrints', _$allDefaultPhotoPaperPrints,
          key: 'all_default_photo_paper_prints');
  static List<PhotosPrintRequestPhotoModel> _$allAddonPhotoPaperPrints(
          PrintingViewmodelStateModel v) =>
      v.allAddonPhotoPaperPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>> _f$allAddonPhotoPaperPrints =
      Field('allAddonPhotoPaperPrints', _$allAddonPhotoPaperPrints,
          key: 'all_addon_photo_paper_prints');
  static List<PhotosPrintRequestPhotoModel> _$allAddonStickerPrints(
          PrintingViewmodelStateModel v) =>
      v.allAddonStickerPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>> _f$allAddonStickerPrints =
      Field('allAddonStickerPrints', _$allAddonStickerPrints,
          key: 'all_addon_sticker_prints');
  static List<PhotosPrintRequestPhotoModel> _$allAddonKeyChainPrints(
          PrintingViewmodelStateModel v) =>
      v.allAddonKeyChainPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>> _f$allAddonKeyChainPrints =
      Field('allAddonKeyChainPrints', _$allAddonKeyChainPrints,
          key: 'all_addon_key_chain_prints');
  static List<PhotosPrintRequestPhotoModel> _$allAddonPosterPrints(
          PrintingViewmodelStateModel v) =>
      v.allAddonPosterPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>> _f$allAddonPosterPrints =
      Field('allAddonPosterPrints', _$allAddonPosterPrints,
          key: 'all_addon_poster_prints');
  static List<PhotosPrintRequestPhotoModel> _$pendingDefaultPhotoPaperPrints(
          PrintingViewmodelStateModel v) =>
      v.pendingDefaultPhotoPaperPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>>
      _f$pendingDefaultPhotoPaperPrints = Field(
          'pendingDefaultPhotoPaperPrints', _$pendingDefaultPhotoPaperPrints,
          key: 'pending_default_photo_paper_prints');
  static List<PhotosPrintRequestPhotoModel> _$pendingAddonPhotoPaperPrints(
          PrintingViewmodelStateModel v) =>
      v.pendingAddonPhotoPaperPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>> _f$pendingAddonPhotoPaperPrints =
      Field('pendingAddonPhotoPaperPrints', _$pendingAddonPhotoPaperPrints,
          key: 'pending_addon_photo_paper_prints');
  static List<PhotosPrintRequestPhotoModel> _$pendingAddonStickerPrints(
          PrintingViewmodelStateModel v) =>
      v.pendingAddonStickerPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>> _f$pendingAddonStickerPrints =
      Field('pendingAddonStickerPrints', _$pendingAddonStickerPrints,
          key: 'pending_addon_sticker_prints');
  static List<PhotosPrintRequestPhotoModel> _$pendingAddonKeyChainPrints(
          PrintingViewmodelStateModel v) =>
      v.pendingAddonKeyChainPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>> _f$pendingAddonKeyChainPrints =
      Field('pendingAddonKeyChainPrints', _$pendingAddonKeyChainPrints,
          key: 'pending_addon_key_chain_prints');
  static List<PhotosPrintRequestPhotoModel> _$pendingAddonPosterPrints(
          PrintingViewmodelStateModel v) =>
      v.pendingAddonPosterPrints;
  static const Field<PrintingViewmodelStateModel,
          List<PhotosPrintRequestPhotoModel>> _f$pendingAddonPosterPrints =
      Field('pendingAddonPosterPrints', _$pendingAddonPosterPrints,
          key: 'pending_addon_poster_prints');

  @override
  final MappableFields<PrintingViewmodelStateModel> fields = const {
    #transaction: _f$transaction,
    #photoSubmissionResponse: _f$photoSubmissionResponse,
    #photosPrintRequest: _f$photosPrintRequest,
    #allDefaultPhotoPaperPrints: _f$allDefaultPhotoPaperPrints,
    #allAddonPhotoPaperPrints: _f$allAddonPhotoPaperPrints,
    #allAddonStickerPrints: _f$allAddonStickerPrints,
    #allAddonKeyChainPrints: _f$allAddonKeyChainPrints,
    #allAddonPosterPrints: _f$allAddonPosterPrints,
    #pendingDefaultPhotoPaperPrints: _f$pendingDefaultPhotoPaperPrints,
    #pendingAddonPhotoPaperPrints: _f$pendingAddonPhotoPaperPrints,
    #pendingAddonStickerPrints: _f$pendingAddonStickerPrints,
    #pendingAddonKeyChainPrints: _f$pendingAddonKeyChainPrints,
    #pendingAddonPosterPrints: _f$pendingAddonPosterPrints,
  };

  static PrintingViewmodelStateModel _instantiate(DecodingData data) {
    return PrintingViewmodelStateModel(
        transaction: data.dec(_f$transaction),
        photoSubmissionResponse: data.dec(_f$photoSubmissionResponse),
        photosPrintRequest: data.dec(_f$photosPrintRequest),
        allDefaultPhotoPaperPrints: data.dec(_f$allDefaultPhotoPaperPrints),
        allAddonPhotoPaperPrints: data.dec(_f$allAddonPhotoPaperPrints),
        allAddonStickerPrints: data.dec(_f$allAddonStickerPrints),
        allAddonKeyChainPrints: data.dec(_f$allAddonKeyChainPrints),
        allAddonPosterPrints: data.dec(_f$allAddonPosterPrints),
        pendingDefaultPhotoPaperPrints:
            data.dec(_f$pendingDefaultPhotoPaperPrints),
        pendingAddonPhotoPaperPrints: data.dec(_f$pendingAddonPhotoPaperPrints),
        pendingAddonStickerPrints: data.dec(_f$pendingAddonStickerPrints),
        pendingAddonKeyChainPrints: data.dec(_f$pendingAddonKeyChainPrints),
        pendingAddonPosterPrints: data.dec(_f$pendingAddonPosterPrints));
  }

  @override
  final Function instantiate = _instantiate;

  static PrintingViewmodelStateModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<PrintingViewmodelStateModel>(map);
  }

  static PrintingViewmodelStateModel fromJson(String json) {
    return ensureInitialized().decodeJson<PrintingViewmodelStateModel>(json);
  }
}

mixin PrintingViewmodelStateModelMappable {
  String toJson() {
    return PrintingViewmodelStateModelMapper.ensureInitialized()
        .encodeJson<PrintingViewmodelStateModel>(
            this as PrintingViewmodelStateModel);
  }

  Map<String, dynamic> toMap() {
    return PrintingViewmodelStateModelMapper.ensureInitialized()
        .encodeMap<PrintingViewmodelStateModel>(
            this as PrintingViewmodelStateModel);
  }

  PrintingViewmodelStateModelCopyWith<PrintingViewmodelStateModel,
          PrintingViewmodelStateModel, PrintingViewmodelStateModel>
      get copyWith => _PrintingViewmodelStateModelCopyWithImpl(
          this as PrintingViewmodelStateModel, $identity, $identity);
  @override
  String toString() {
    return PrintingViewmodelStateModelMapper.ensureInitialized()
        .stringifyValue(this as PrintingViewmodelStateModel);
  }

  @override
  bool operator ==(Object other) {
    return PrintingViewmodelStateModelMapper.ensureInitialized()
        .equalsValue(this as PrintingViewmodelStateModel, other);
  }

  @override
  int get hashCode {
    return PrintingViewmodelStateModelMapper.ensureInitialized()
        .hashValue(this as PrintingViewmodelStateModel);
  }
}

extension PrintingViewmodelStateModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, PrintingViewmodelStateModel, $Out> {
  PrintingViewmodelStateModelCopyWith<$R, PrintingViewmodelStateModel, $Out>
      get $asPrintingViewmodelStateModel => $base
          .as((v, t, t2) => _PrintingViewmodelStateModelCopyWithImpl(v, t, t2));
}

abstract class PrintingViewmodelStateModelCopyWith<
    $R,
    $In extends PrintingViewmodelStateModel,
    $Out> implements ClassCopyWith<$R, $In, $Out> {
  TransactionModelCopyWith<$R, TransactionModel, TransactionModel>
      get transaction;
  ListCopyWith<
      $R,
      PhotosSubmitResponseDataModel,
      PhotosSubmitResponseDataModelCopyWith<$R, PhotosSubmitResponseDataModel,
          PhotosSubmitResponseDataModel>> get photoSubmissionResponse;
  PhotosPrintRequestModelCopyWith<$R, PhotosPrintRequestModel,
      PhotosPrintRequestModel> get photosPrintRequest;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allDefaultPhotoPaperPrints;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allAddonPhotoPaperPrints;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allAddonStickerPrints;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allAddonKeyChainPrints;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allAddonPosterPrints;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingDefaultPhotoPaperPrints;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingAddonPhotoPaperPrints;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingAddonStickerPrints;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingAddonKeyChainPrints;
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingAddonPosterPrints;
  $R call(
      {TransactionModel? transaction,
      List<PhotosSubmitResponseDataModel>? photoSubmissionResponse,
      PhotosPrintRequestModel? photosPrintRequest,
      List<PhotosPrintRequestPhotoModel>? allDefaultPhotoPaperPrints,
      List<PhotosPrintRequestPhotoModel>? allAddonPhotoPaperPrints,
      List<PhotosPrintRequestPhotoModel>? allAddonStickerPrints,
      List<PhotosPrintRequestPhotoModel>? allAddonKeyChainPrints,
      List<PhotosPrintRequestPhotoModel>? allAddonPosterPrints,
      List<PhotosPrintRequestPhotoModel>? pendingDefaultPhotoPaperPrints,
      List<PhotosPrintRequestPhotoModel>? pendingAddonPhotoPaperPrints,
      List<PhotosPrintRequestPhotoModel>? pendingAddonStickerPrints,
      List<PhotosPrintRequestPhotoModel>? pendingAddonKeyChainPrints,
      List<PhotosPrintRequestPhotoModel>? pendingAddonPosterPrints});
  PrintingViewmodelStateModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
      Then<$Out2, $R2> t);
}

class _PrintingViewmodelStateModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, PrintingViewmodelStateModel, $Out>
    implements
        PrintingViewmodelStateModelCopyWith<$R, PrintingViewmodelStateModel,
            $Out> {
  _PrintingViewmodelStateModelCopyWithImpl(
      super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<PrintingViewmodelStateModel> $mapper =
      PrintingViewmodelStateModelMapper.ensureInitialized();
  @override
  TransactionModelCopyWith<$R, TransactionModel, TransactionModel>
      get transaction =>
          $value.transaction.copyWith.$chain((v) => call(transaction: v));
  @override
  ListCopyWith<
      $R,
      PhotosSubmitResponseDataModel,
      PhotosSubmitResponseDataModelCopyWith<$R, PhotosSubmitResponseDataModel,
          PhotosSubmitResponseDataModel>> get photoSubmissionResponse =>
      ListCopyWith(
          $value.photoSubmissionResponse,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(photoSubmissionResponse: v));
  @override
  PhotosPrintRequestModelCopyWith<$R, PhotosPrintRequestModel,
          PhotosPrintRequestModel>
      get photosPrintRequest => $value.photosPrintRequest.copyWith
          .$chain((v) => call(photosPrintRequest: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allDefaultPhotoPaperPrints =>
      ListCopyWith(
          $value.allDefaultPhotoPaperPrints,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(allDefaultPhotoPaperPrints: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allAddonPhotoPaperPrints =>
      ListCopyWith(
          $value.allAddonPhotoPaperPrints,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(allAddonPhotoPaperPrints: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allAddonStickerPrints =>
      ListCopyWith($value.allAddonStickerPrints, (v, t) => v.copyWith.$chain(t),
          (v) => call(allAddonStickerPrints: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allAddonKeyChainPrints =>
      ListCopyWith(
          $value.allAddonKeyChainPrints,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(allAddonKeyChainPrints: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get allAddonPosterPrints =>
      ListCopyWith($value.allAddonPosterPrints, (v, t) => v.copyWith.$chain(t),
          (v) => call(allAddonPosterPrints: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingDefaultPhotoPaperPrints =>
      ListCopyWith(
          $value.pendingDefaultPhotoPaperPrints,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(pendingDefaultPhotoPaperPrints: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingAddonPhotoPaperPrints =>
      ListCopyWith(
          $value.pendingAddonPhotoPaperPrints,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(pendingAddonPhotoPaperPrints: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingAddonStickerPrints =>
      ListCopyWith(
          $value.pendingAddonStickerPrints,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(pendingAddonStickerPrints: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingAddonKeyChainPrints =>
      ListCopyWith(
          $value.pendingAddonKeyChainPrints,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(pendingAddonKeyChainPrints: v));
  @override
  ListCopyWith<
      $R,
      PhotosPrintRequestPhotoModel,
      PhotosPrintRequestPhotoModelCopyWith<$R, PhotosPrintRequestPhotoModel,
          PhotosPrintRequestPhotoModel>> get pendingAddonPosterPrints =>
      ListCopyWith(
          $value.pendingAddonPosterPrints,
          (v, t) => v.copyWith.$chain(t),
          (v) => call(pendingAddonPosterPrints: v));
  @override
  $R call(
          {TransactionModel? transaction,
          List<PhotosSubmitResponseDataModel>? photoSubmissionResponse,
          PhotosPrintRequestModel? photosPrintRequest,
          List<PhotosPrintRequestPhotoModel>? allDefaultPhotoPaperPrints,
          List<PhotosPrintRequestPhotoModel>? allAddonPhotoPaperPrints,
          List<PhotosPrintRequestPhotoModel>? allAddonStickerPrints,
          List<PhotosPrintRequestPhotoModel>? allAddonKeyChainPrints,
          List<PhotosPrintRequestPhotoModel>? allAddonPosterPrints,
          List<PhotosPrintRequestPhotoModel>? pendingDefaultPhotoPaperPrints,
          List<PhotosPrintRequestPhotoModel>? pendingAddonPhotoPaperPrints,
          List<PhotosPrintRequestPhotoModel>? pendingAddonStickerPrints,
          List<PhotosPrintRequestPhotoModel>? pendingAddonKeyChainPrints,
          List<PhotosPrintRequestPhotoModel>? pendingAddonPosterPrints}) =>
      $apply(FieldCopyWithData({
        if (transaction != null) #transaction: transaction,
        if (photoSubmissionResponse != null)
          #photoSubmissionResponse: photoSubmissionResponse,
        if (photosPrintRequest != null) #photosPrintRequest: photosPrintRequest,
        if (allDefaultPhotoPaperPrints != null)
          #allDefaultPhotoPaperPrints: allDefaultPhotoPaperPrints,
        if (allAddonPhotoPaperPrints != null)
          #allAddonPhotoPaperPrints: allAddonPhotoPaperPrints,
        if (allAddonStickerPrints != null)
          #allAddonStickerPrints: allAddonStickerPrints,
        if (allAddonKeyChainPrints != null)
          #allAddonKeyChainPrints: allAddonKeyChainPrints,
        if (allAddonPosterPrints != null)
          #allAddonPosterPrints: allAddonPosterPrints,
        if (pendingDefaultPhotoPaperPrints != null)
          #pendingDefaultPhotoPaperPrints: pendingDefaultPhotoPaperPrints,
        if (pendingAddonPhotoPaperPrints != null)
          #pendingAddonPhotoPaperPrints: pendingAddonPhotoPaperPrints,
        if (pendingAddonStickerPrints != null)
          #pendingAddonStickerPrints: pendingAddonStickerPrints,
        if (pendingAddonKeyChainPrints != null)
          #pendingAddonKeyChainPrints: pendingAddonKeyChainPrints,
        if (pendingAddonPosterPrints != null)
          #pendingAddonPosterPrints: pendingAddonPosterPrints
      }));
  @override
  PrintingViewmodelStateModel $make(CopyWithData data) =>
      PrintingViewmodelStateModel(
          transaction: data.get(#transaction, or: $value.transaction),
          photoSubmissionResponse: data.get(#photoSubmissionResponse,
              or: $value.photoSubmissionResponse),
          photosPrintRequest:
              data.get(#photosPrintRequest, or: $value.photosPrintRequest),
          allDefaultPhotoPaperPrints: data.get(#allDefaultPhotoPaperPrints,
              or: $value.allDefaultPhotoPaperPrints),
          allAddonPhotoPaperPrints: data.get(#allAddonPhotoPaperPrints,
              or: $value.allAddonPhotoPaperPrints),
          allAddonStickerPrints: data.get(#allAddonStickerPrints,
              or: $value.allAddonStickerPrints),
          allAddonKeyChainPrints: data.get(#allAddonKeyChainPrints,
              or: $value.allAddonKeyChainPrints),
          allAddonPosterPrints:
              data.get(#allAddonPosterPrints, or: $value.allAddonPosterPrints),
          pendingDefaultPhotoPaperPrints: data.get(
              #pendingDefaultPhotoPaperPrints,
              or: $value.pendingDefaultPhotoPaperPrints),
          pendingAddonPhotoPaperPrints: data.get(#pendingAddonPhotoPaperPrints,
              or: $value.pendingAddonPhotoPaperPrints),
          pendingAddonStickerPrints: data.get(#pendingAddonStickerPrints,
              or: $value.pendingAddonStickerPrints),
          pendingAddonKeyChainPrints: data.get(#pendingAddonKeyChainPrints,
              or: $value.pendingAddonKeyChainPrints),
          pendingAddonPosterPrints: data.get(#pendingAddonPosterPrints,
              or: $value.pendingAddonPosterPrints));

  @override
  PrintingViewmodelStateModelCopyWith<$R2, PrintingViewmodelStateModel, $Out2>
      $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
          _PrintingViewmodelStateModelCopyWithImpl($value, $cast, t);
}

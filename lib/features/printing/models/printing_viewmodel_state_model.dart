import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/photos_submit_response_model.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/features/printing/models/photos_print_request_model.dart';

part 'printing_viewmodel_state_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PrintingViewmodelStateModel with PrintingViewmodelStateModelMappable {
  const PrintingViewmodelStateModel({
    required this.transaction,
    required this.photoSubmissionResponse,
    required this.photosPrintRequest,
    required this.allDefaultPhotoPaperPrints,
    required this.allAddonPhotoPaperPrints,
    required this.allAddonStickerPrints,
    required this.allAddonKeyChainPrints,
    required this.allAddonPosterPrints,
    required this.pendingDefaultPhotoPaperPrints,
    required this.pendingAddonPhotoPaperPrints,
    required this.pendingAddonStickerPrints,
    required this.pendingAddonKeyChainPrints,
    required this.pendingAddonPosterPrints,
  });

  final TransactionModel transaction;
  final PhotosSubmitResponseModel photoSubmissionResponse;
  final PhotosPrintRequestModel photosPrintRequest;
  final List<PhotosPrintRequestPhotoModel> allDefaultPhotoPaperPrints;
  final List<PhotosPrintRequestPhotoModel> allAddonPhotoPaperPrints;
  final List<PhotosPrintRequestPhotoModel> allAddonStickerPrints;
  final List<PhotosPrintRequestPhotoModel> allAddonKeyChainPrints;
  final List<PhotosPrintRequestPhotoModel> allAddonPosterPrints;
  final List<PhotosPrintRequestPhotoModel> pendingDefaultPhotoPaperPrints;
  final List<PhotosPrintRequestPhotoModel> pendingAddonPhotoPaperPrints;
  final List<PhotosPrintRequestPhotoModel> pendingAddonStickerPrints;
  final List<PhotosPrintRequestPhotoModel> pendingAddonKeyChainPrints;
  final List<PhotosPrintRequestPhotoModel> pendingAddonPosterPrints;

  // List<PhotosPrintRequestPhotoModel> get allDefaultPhotoPaperPrints =>
  //     photoSubmissionResponse
  //         .map((e) => PhotosPrintRequestPhotoModel(
  //               photoId: e.photoId,
  //               photoUrl: e.photoUrl,
  //               printType: state.transaction.defaultPrints.printType,
  //               quantity: 1, // default prints are always 1 for each photo
  //             ))
  //         .toList();
  // List<PhotosPrintRequestPhotoModel> get allAddonPhotoPaperPrints =>
  //     photosPrintRequest.photos
  //         .where((photo) => photo.printType == PrintType.photoPaper)
  //         .toList();
  // List<PhotosPrintRequestPhotoModel> get allAddonStickerPrints =>
  //     photosPrintRequest.photos
  //         .where((photo) => photo.printType == PrintType.sticker)
  //         .toList();
  // List<PhotosPrintRequestPhotoModel> get allAddonKeyChainPrints =>
  //     photosPrintRequest.photos
  //         .where((photo) => photo.printType == PrintType.keyChain)
  //         .toList();
  // List<PhotosPrintRequestPhotoModel> get allAddonPosterPrints =>
  //     photosPrintRequest.photos
  //         .where((photo) => photo.printType == PrintType.poster)
  //         .toList();
}

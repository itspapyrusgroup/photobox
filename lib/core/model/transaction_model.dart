import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/photo_path_model.dart';

part 'transaction_model.mapper.dart';

@MappableEnum(caseStyle: CaseStyle.upperSnakeCase)
enum PrintType { photoPaper, sticker, keyChain, poster }

@MappableEnum(caseStyle: CaseStyle.upperSnakeCase)
enum TransactionStatus { takePicture, editPhoto }

@MappableClass(caseStyle: CaseStyle.snakeCase)
class TransactionModel with TransactionModelMappable {
  const TransactionModel({
    required this.addonPrints,
    required this.branchId,
    required this.customerEmail,
    required this.customerId,
    required this.customerInstagram,
    required this.customerName,
    required this.customerPhone,
    required this.packageId,
    required this.defaultPrints,
    required this.transactionCode,
    required this.transactionId,
    required this.transactionStatus,
    required this.serviceSettings,
    this.photos,
  });

  final List<PhotoPrintModel> addonPrints;
  final int branchId;
  final String customerEmail;
  final String customerId;
  final String customerInstagram;
  final String customerName;
  final String customerPhone;
  final int packageId;
  final PhotoPrintModel defaultPrints;
  final String transactionCode;
  final String transactionId;
  final TransactionStatus transactionStatus;
  final ServiceSettingsModel serviceSettings;
  final List<PhotoPathModel>? photos;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PhotoPrintModel with PhotoPrintModelMappable {
  const PhotoPrintModel({
    required this.printType,
    required this.quantity,
  });

  final PrintType printType;
  final int quantity;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class ServiceSettingsModel with ServiceSettingsModelMappable {
  const ServiceSettingsModel({
    this.maxPhotos,
    required this.sessionTimeout,
    required this.captureDelay,
    required this.continuousCapturing,
    required this.previewTimeout,
    required this.retryLimit,
    required this.editablePhotos,
    required this.canvasSize,
    required this.editDuration,
    required this.selectLimit,
  });

  final int? maxPhotos;
  final int sessionTimeout;
  final int captureDelay;
  final bool? continuousCapturing;
  final int previewTimeout;
  final int retryLimit;
  final int editablePhotos;
  final String canvasSize;
  final int editDuration;
  final int selectLimit;
}

// {
//   "branch_id": 29,
//   "customer_email": "xamadmuzakir@gmail.com",
//   "customer_id": "6a5a7d57-418d-4d49-92d1-4b98ebe762e8",
//   "customer_instagram": "",
//   "customer_name": "Nirmala",
//   "customer_phone": "089123874713",
//   "package_id": 117,
//   "service_settings": {
//     "canvas_size": "1920x1080",
//     "capture_delay": 5,
//     "edit_duration": 70,
//     "editable_photos": 5,
//     "max_photos": 6,
//     "preview_timeout": 10,
//     "retry_limit": 3,
//     "select_limit": 10,
//     "session_timeout": 300
//   },
//   "transaction_code": "CR.62391d76b82f2734de43",
//   "transaction_id": "2729cb44-e2f0-4e54-bda5-d25af1e148e9",
//   "transaction_status": "EDIT_PHOTO",
//   "device_ip": "192.168.1.4"
// }

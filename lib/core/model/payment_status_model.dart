import 'package:dart_mappable/dart_mappable.dart';

part 'payment_status_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PaymentStatusModel with PaymentStatusModelMappable {
  const PaymentStatusModel({
    // required this.branches,
    // required this.customers,
    // required this.id,
    // required this.packages,
    // required this.paymentChannel,
    // required this.paymentDate,
    // required this.paymentProcessedBy,
    // required this.paymentProcessedMethod,
    // required this.paymentProcessorId,
    required this.paymentStatus,
    // required this.serviceType,
    // required this.totalPrice,
    // required this.transactionCategory,
    required this.transactionCode,
    // required this.transactionStatus,
  });

  // final BranchesModel branches;
  // final CustomersModel customers;
  // final String id;
  // final PackagesModel packages;
  // final String paymentChannel;
  // final String paymentDate;
  // final String paymentProcessedBy;
  // final String paymentProcessedMethod;
  // final dynamic paymentProcessorId;
  final PaymentStatus paymentStatus;
  // final dynamic serviceType;
  // final int totalPrice;
  // final String transactionCategory;
  final String transactionCode;
  // final TransactionStatus transactionStatus;
}

// @MappableClass(caseStyle: CaseStyle.snakeCase)
// class BranchesModel with BranchesModelMappable {
//   const BranchesModel({
//     required this.data,
//   });

//   final BranchModel data;
// }

// @MappableClass(caseStyle: CaseStyle.snakeCase)
// class CustomersModel with CustomersModelMappable {
//   const CustomersModel({
//     required this.data,
//   });

//   final CustomersDataModel data;
// }

// @MappableClass(caseStyle: CaseStyle.snakeCase)
// class CustomersDataModel with CustomersDataModelMappable {
//   const CustomersDataModel({
//     required this.email,
//     required this.id,
//     required this.instagram,
//     required this.name,
//     required this.phone,
//   });

//   final String email;
//   final String id;
//   final String instagram;
//   final String name;
//   final String phone;
// }

// @MappableClass(caseStyle: CaseStyle.snakeCase)
// class PackagesModel with PackagesModelMappable {
//   const PackagesModel({
//     required this.data,
//   });

//   final PackagesDataModel data;
// }

// @MappableClass(caseStyle: CaseStyle.snakeCase)
// class PackagesDataModel with PackagesDataModelMappable {
//   const PackagesDataModel({
//     required this.canvasSize,
//     required this.captureDelay,
//     required this.description,
//     required this.editDuration,
//     required this.editablePhotos,
//     this.image,
//     required this.maxPhotos,
//     required this.packageCategoryId,
//     required this.packageId,
//     required this.packageName,
//     required this.previewTimeout,
//     required this.price,
//     required this.retryLimit,
//     required this.selectLimit,
//     required this.sessionTimeout,
//   });

//   final String canvasSize;
//   final int captureDelay;
//   final String description;
//   final int editDuration;
//   final int editablePhotos;
//   final String? image;
//   final int maxPhotos;
//   final int packageCategoryId;
//   final int packageId;
//   final String packageName;
//   final int previewTimeout;
//   final int price;
//   final int retryLimit;
//   final int selectLimit;
//   final int sessionTimeout;
// }

@MappableEnum(caseStyle: CaseStyle.upperSnakeCase)
enum PaymentStatus { pending, paid, failed }

// {
//   "branches": {
//     "data": {
//       "branch_address": "Palestine Walk, Balonggede, Regol, Bandung City, West Java, Java, 40251, Indonesia",
//       "branch_id": 29,
//       "branch_latitude": -6.921678,
//       "branch_longitude": 107.607151,
//       "branch_name": "Papyrus Bengawan Bandung",
//       "branch_type": "Standalone",
//       "company_id": 28,
//       "created_at": "2025-01-31T15:47:26.349392",
//       "created_by": "johndoe",
//       "file_retention_days": 30,
//       "image": "",
//       "locked_file_price": 5000,
//       "online_payment_enabled": true,
//       "operational_hours": "10:47 - 22:48",
//       "phone_number": "+6219092819101918",
//       "services": null,
//       "status": "ACTIVE",
//       "tax_enabled": true,
//       "tax_percentage": 10,
//       "updated_at": "2025-01-31T15:47:26.349392",
//       "updated_by": "superadm"
//     },
//     "id": 29
//   },
//   "customers": {
//     "data": {
//       "email": "hary.suryanto01@gmail.com",
//       "id": "6a5a7d57-418d-4d49-92d1-4b98ebe762e8",
//       "instagram": "",
//       "name": "Hary",
//       "phone": "089123874713",
//       "updated_at": "2025-04-25T15:01:18.275818",
//       "verification_code": "577806",
//       "verification_expires_at": "2025-04-22T18:31:52"
//     },
//     "id": "6a5a7d57-418d-4d49-92d1-4b98ebe762e8"
//   },
//   "id": "2f61ae54-26bc-49ca-979a-1845b5d14a0d",
//   "packages": {
//     "data": {
//       "canvas_size": "4R",
//       "capture_delay": 5,
//       "created_at": "2025-04-03T22:43:27.075244",
//       "created_by": "johndoe",
//       "description": "Jumlah Pose: 6 pose \nFile yang Didapat: 6 file asli + 2 file edit \nCetakan: 2 cetakan (4R) \nHarga: Rp 55.000",
//       "edit_duration": 600,
//       "editable_photos": 2,
//       "image": "",
//       "max_photos": 6,
//       "package_category_id": 91,
//       "package_id": 118,
//       "package_name": "Paket Basic 2 Cetakan",
//       "preview_timeout": 10,
//       "price": 55000,
//       "retry_limit": 5,
//       "select_limit": 6,
//       "session_timeout": 300,
//       "updated_at": "2025-04-03T22:43:27.075244",
//       "updated_by": "superadm"
//     },
//     "id": 118
//   },
//   "payment_channel": "QRIS",
//   "payment_date": "2025-04-25T16:09:17.866",
//   "payment_processed_by": "SYSTEM",
//   "payment_processed_method": "QR_CODE",
//   "payment_processor_id": null,
//   "payment_status": "PAID",
//   "service_type": null,
//   "total_price": 146160,
//   "transaction_category": "PACKAGE",
//   "transaction_code": "CR978311",
//   "transaction_status": "TAKE_PICTURE",
// }

import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';

part 'photos_print_request_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PhotosPrintRequestModel with PhotosPrintRequestModelMappable {
  const PhotosPrintRequestModel({
    required this.transactionId,
    required this.autoPrint,
    required this.printerName,
    required this.photos,
  });

  final String transactionId;
  final bool autoPrint;
  final String printerName;
  final List<PhotosPrintRequestPhotoModel> photos;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PhotosPrintRequestPhotoModel with PhotosPrintRequestPhotoModelMappable {
  const PhotosPrintRequestPhotoModel({
    required this.photoId,
    required this.photoUrl,
    required this.printType,
    required this.quantity,
  });

  final String photoId;
  final String photoUrl;
  final PrintType printType;
  final int quantity;
}

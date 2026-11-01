import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';

part 'transaction_photos_print_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class TransactionPhotosPrintModel with TransactionPhotosPrintModelMappable {
  const TransactionPhotosPrintModel({
    required this.transactionId,
    required this.defaultPrints,
    required this.addonPrints,
  });

  final String transactionId;
  final List<PhotoModel> defaultPrints;
  final List<PhotoModel> addonPrints;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PhotoModel with PhotoModelMappable {
  const PhotoModel({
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

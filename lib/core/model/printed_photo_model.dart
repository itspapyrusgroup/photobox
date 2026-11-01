import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';

part 'printed_photo_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PrintedPhotoModel with PrintedPhotoModelMappable {
  const PrintedPhotoModel({
    required this.printQueueId,
    required this.photoUrl,
    required this.photoId,
    required this.printType,
    required this.quantity,
  });

  final String printQueueId;
  final String photoUrl;
  final String photoId;
  final PrintType printType;
  final int quantity;
}

// {
//   "print_queue_id": "6900f9a8-a85b-4d00-bd2d-8cd1c1f75915",
//   "photo_url": "photobox/20250502/CR589665/CANVAS_0.jpg",
//   "photo_id": "532e43f5-2bb0-4b05-bc80-0225d457b1e7",
//   "print_type": "PHOTO_PAPER",
//   "quantity": 1
// }

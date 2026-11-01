import 'package:dart_mappable/dart_mappable.dart';

part 'submitted_photo_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class SubmittedPhotoModel with SubmittedPhotoModelMappable {
  const SubmittedPhotoModel({
    required this.photoId,
    required this.photoUrl,
    required this.transactionId,
    required this.deviceIp,
  });

  final String photoId;
  final String photoUrl;
  final String transactionId;
  final String deviceIp;
}

// {
//   "photo_id": "b92b3724-47a6-4e40-a8dd-84c13666041e",
//   "photo_url": "/photobox/20250428/CR871085/CAPTURE_0.jpg",
//   "transaction_id": "79adfbd4-3c35-49ef-982a-51222b5b03da",
//   "device_ip": "192.168.1.4",
// };

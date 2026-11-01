import 'package:dart_mappable/dart_mappable.dart';

part 'photos_submit_response_model.mapper.dart';

typedef PhotosSubmitResponseModel = List<PhotosSubmitResponseDataModel>;

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PhotosSubmitResponseDataModel with PhotosSubmitResponseDataModelMappable {
  const PhotosSubmitResponseDataModel({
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

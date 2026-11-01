import 'package:dart_mappable/dart_mappable.dart';

part 'photos_submit_request_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PhotosSubmitRequestModel with PhotosSubmitRequestModelMappable {
  const PhotosSubmitRequestModel({
    required this.transactionId,
    required this.photos,
  });

  final String transactionId;
  final List<PhotoModel> photos;
}

@MappableClass(caseStyle: CaseStyle.snakeCase)
class PhotoModel with PhotoModelMappable {
  const PhotoModel({
    required this.photoUrl,
    required this.isSelected,
    required this.isEdited,
  });

  final String photoUrl;
  final bool isSelected;
  final bool isEdited;
}

import 'package:dart_mappable/dart_mappable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/photo_path_model.dart';
import 'package:papyrusphotobox/features/editing/model/submitted_photo_model.dart';

part 'canvas_upload_and_submission_response_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class CanvasUploadAndSubmissionResponseModel
    with CanvasUploadAndSubmissionResponseModelMappable {
  const CanvasUploadAndSubmissionResponseModel({
    required this.upload,
    required this.submission,
  });

  final List<Either<Failure, PhotoPathModel>> upload;
  final Either<Failure, List<SubmittedPhotoModel>> submission;
}

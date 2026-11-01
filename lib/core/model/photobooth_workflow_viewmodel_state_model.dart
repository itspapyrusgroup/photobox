import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';

part 'photobooth_workflow_viewmodel_state_model.mapper.dart';

@MappableClass()
class PhotoboothWorkflowViewmodelStateModel
    with PhotoboothWorkflowViewmodelStateModelMappable {
  const PhotoboothWorkflowViewmodelStateModel({
    required this.transaction,
    required this.capturedPhoto,
  });

  final TransactionModel transaction;
  final List<PhotoFileModel> capturedPhoto;
}

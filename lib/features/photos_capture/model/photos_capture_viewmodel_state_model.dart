import 'package:camera/camera.dart';
import 'package:dart_mappable/dart_mappable.dart';
import 'package:papyrusphotobox/core/model/photo_path_model.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';

part 'photos_capture_viewmodel_state_model.mapper.dart';

@MappableClass()
class PhotosCaptureViewmodelStateModel
    with PhotosCaptureViewmodelStateModelMappable {
  const PhotosCaptureViewmodelStateModel({
    required this.transaction,
    this.camController,
    required this.sessionTimerSeconds,
    required this.captureTimerSeconds,
    required this.previewTimerSeconds,
    this.photosQuota,
    required this.capturedPhotoPaths,
    required this.remainingSessionSeconds,
    required this.remainingCaptureSeconds,
    required this.remainingPreviewSeconds,
    required this.remainingRetake,
    required this.continuousCapturing,
    required this.isCapturing,
  });

  final TransactionModel transaction;
  final CameraController? camController;
  final int sessionTimerSeconds;
  final int captureTimerSeconds;
  final int previewTimerSeconds;
  final int? photosQuota;
  final List<PhotoPathModel> capturedPhotoPaths;
  final int remainingSessionSeconds;
  final int remainingCaptureSeconds;
  final int remainingPreviewSeconds;
  final int remainingRetake;
  final bool continuousCapturing;
  final bool isCapturing;

  bool get isSessionActive => remainingSessionSeconds > 0;
  bool get isCaptureCountdownRunning =>
      isSessionActive && remainingCaptureSeconds > 0;
  bool get isPreviewing => isSessionActive && remainingPreviewSeconds > 0;
  bool get isPhotosQuotaReached =>
      photosQuota != null ? capturedPhotoPaths.length >= photosQuota! : false;
  bool get isRetakeQuotaReached => remainingRetake <= 0;
}

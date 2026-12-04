import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/photo_file_model.dart';
import 'package:papyrusphotobox/core/model/photobooth_workflow_viewmodel_state_model.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/repositories/photobooth_workflow_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'photobooth_workflow_viewmodel.g.dart';

@Riverpod(keepAlive: true)
class PhotoboothWorkflowViewmodel extends _$PhotoboothWorkflowViewmodel {
  final _initialState = const PhotoboothWorkflowViewmodelStateModel(
    transaction: TransactionModel(
      transactionId: '',
      transactionCode: '',
      transactionStatus: TransactionStatus.takePicture,
      customerName: '',
      customerEmail: '',
      customerInstagram: '',
      customerPhone: '',
      customerId: '',
      packageId: 0,
      addonPrints: [],
      defaultPrints: PhotoPrintModel(
        printType: PrintType.photoPaper,
        quantity: 0,
      ),
      branchId: 0,
      serviceSettings: ServiceSettingsModel(
        maxPhotos: null,
        sessionTimeout: 0,
        captureDelay: 0,
        continuousCapturing: false,
        previewTimeout: 0,
        retryLimit: 0,
        editablePhotos: 0,
        canvasSize: '',
        editDuration: 0,
        selectLimit: 0,
      ),
      photos: [],
    ),
    capturedPhoto: [],
  );

  @override
  PhotoboothWorkflowViewmodelStateModel build() => _initialState;

  void setTransaction(TransactionModel transaction) {
    // Transaksi lain: buang foto sesi sebelumnya. Tanpa ini, tahap edit memakai foto transaksi
    // sebelumnya (state keepAlive tidak pernah di-reset) dan, di mode cloud, mengunggahnya ulang
    // sebagai foto transaksi baru.
    final isOtherTransaction =
        state.transaction.transactionCode != transaction.transactionCode;
    state = state.copyWith(
      transaction: transaction,
      capturedPhoto: isOtherTransaction ? const [] : state.capturedPhoto,
    );
  }

  void setCapturedPhotos(List<PhotoFileModel> photos) {
    state = state.copyWith(capturedPhoto: photos);
  }

  void reset() {
    state = _initialState;
  }
}

@riverpod
class TransactionStatusUpdateViewmodel
    extends _$TransactionStatusUpdateViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<Failure, Map<String, dynamic>>> updateNextStatus(
    NextStatus nextStatus,
  ) async {
    state = const AsyncValue.loading();

    final transactionCode = ref.read(photoboothWorkflowViewmodelProvider
        .select((v) => v.transaction.transactionCode));
    final res =
        await ref.read(photoboothWorkflowRepositoryProvider).updateNextStatus(
              transactionCode: transactionCode,
              nextStatus: nextStatus,
            );

    res.fold(
      (l) => state = AsyncValue.error(l, StackTrace.current),
      (r) => state = const AsyncValue.data(null),
    );

    return res;
  }
}

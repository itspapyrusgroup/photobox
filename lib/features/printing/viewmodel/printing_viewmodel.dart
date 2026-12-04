import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:papyrusphotobox/core/failure/failure.dart';
import 'package:papyrusphotobox/core/model/photos_submit_response_model.dart';
import 'package:papyrusphotobox/core/model/printed_photo_model.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/model/transaction_photos_print_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/features/printing/models/photos_print_request_model.dart';
import 'package:papyrusphotobox/features/printing/models/printing_viewmodel_state_model.dart';
import 'package:papyrusphotobox/features/printing/repositories/printing_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'printing_viewmodel.g.dart';

@riverpod
Future<bool> getIsPrinterAvailable(Ref ref, String printer) async {
  final res = await ref.watch(printingRepositoryProvider).printerList();
  return res.fold((l) => false, (r) => r.contains(printer));
}

/// Printer tidak tersedia di perangkat/BFF (mis. mode cloud: BFF di VPS tanpa printer): tetap masukkan
/// foto ke antrean cetak (Print Queue Management di admin) supaya operator/kasir yang mencetak.
/// `auto_print=false` dan `printer_name=''` membuat BFF hanya mencatat antrean. Hasilnya TIDAK ditandai
/// selesai (berbeda dengan cetak otomatis). Kegagalan hanya dicatat; alur tetap lanjut ke instruksi.
Future<void> queuePrintsForOperator(WidgetRef ref) async {
  try {
    final req =
        ref.read(printingViewmodelProvider.select((v) => v.photosPrintRequest));
    if (req.photos.isEmpty) return;
    final res = await ref
        .read(printingRepositoryProvider)
        .photosPrint(req.copyWith(autoPrint: false, printerName: ''));
    res.fold(
      (l) => debugPrint('[queuePrintsForOperator] gagal: $l'),
      (r) => debugPrint('[queuePrintsForOperator] ${r.length} antrean dibuat'),
    );
  } catch (e) {
    debugPrint('[queuePrintsForOperator] error: $e');
  }
}

@Riverpod(keepAlive: true)
class PrintingViewmodel extends _$PrintingViewmodel {
  @override
  PrintingViewmodelStateModel build() {
    final autoPrint = ref.watch(deviceConfigurationsNotifierProvider
        .select((v) => v.serviceType?.autoPrint == true));
    final printerName =
        ref.watch(configurationsNotifierProvider.select((v) => v.usedPrinter));
    final transaction = ref.watch(
        photoboothWorkflowViewmodelProvider.select((v) => v.transaction));

    return _initialState.copyWith(
      transaction: transaction,
      photosPrintRequest: _initialState.photosPrintRequest.copyWith(
        autoPrint: autoPrint,
        printerName: printerName,
        transactionId: transaction.transactionId,
      ),
    );
  }

  void setPhotoSubmissionResponse(
    PhotosSubmitResponseModel photoSubmissionResponse,
  ) {
    state = state.copyWith(photoSubmissionResponse: photoSubmissionResponse);
  }

  void setPhotosPrintRequest(
    TransactionPhotosPrintModel transactionPhotosPrint,
  ) {
    final defaultPrints = transactionPhotosPrint.defaultPrints
        .map((e) => PhotosPrintRequestPhotoModel(
              photoId: e.photoId,
              photoUrl: e.photoUrl,
              printType: e.printType,
              quantity: e.quantity,
            ))
        .toList();
    final addonPrints = transactionPhotosPrint.addonPrints
        .map((e) => PhotosPrintRequestPhotoModel(
              photoId: e.photoId,
              photoUrl: e.photoUrl,
              printType: e.printType,
              quantity: e.quantity,
            ))
        .toList();

    state = state.copyWith(
      photosPrintRequest: state.photosPrintRequest.copyWith(
        transactionId: transactionPhotosPrint.transactionId,
        photos: [...defaultPrints, ...addonPrints],
      ),
      allDefaultPhotoPaperPrints: defaultPrints,
      allAddonPhotoPaperPrints: addonPrints
          .where((photo) => photo.printType == PrintType.photoPaper)
          .toList(),
      allAddonStickerPrints: addonPrints
          .where((photo) => photo.printType == PrintType.sticker)
          .toList(),
      allAddonKeyChainPrints: addonPrints
          .where((photo) => photo.printType == PrintType.keyChain)
          .toList(),
      allAddonPosterPrints: addonPrints
          .where((photo) => photo.printType == PrintType.poster)
          .toList(),
      pendingDefaultPhotoPaperPrints: defaultPrints,
      pendingAddonPhotoPaperPrints: addonPrints
          .where((photo) => photo.printType == PrintType.photoPaper)
          .toList(),
      pendingAddonStickerPrints: addonPrints
          .where((photo) => photo.printType == PrintType.sticker)
          .toList(),
      pendingAddonKeyChainPrints: addonPrints
          .where((photo) => photo.printType == PrintType.keyChain)
          .toList(),
      pendingAddonPosterPrints: addonPrints
          .where((photo) => photo.printType == PrintType.poster)
          .toList(),
    );
  }

  void removePrintFromPending(String photoId, PrintType printType) {
    state = state.copyWith(
      pendingDefaultPhotoPaperPrints: printType == PrintType.photoPaper
          ? state.pendingDefaultPhotoPaperPrints
              .where((photo) => photo.photoId != photoId)
              .toList()
          : null,
      pendingAddonPhotoPaperPrints: printType == PrintType.photoPaper
          ? state.pendingAddonPhotoPaperPrints
              .where((photo) => photo.photoId != photoId)
              .toList()
          : null,
      pendingAddonStickerPrints: printType == PrintType.sticker
          ? state.pendingAddonStickerPrints
              .where((photo) => photo.photoId != photoId)
              .toList()
          : null,
      pendingAddonKeyChainPrints: printType == PrintType.keyChain
          ? state.pendingAddonKeyChainPrints
              .where((photo) => photo.photoId != photoId)
              .toList()
          : null,
      pendingAddonPosterPrints: printType == PrintType.poster
          ? state.pendingAddonPosterPrints
              .where((photo) => photo.photoId != photoId)
              .toList()
          : null,
    );
  }

  final _initialState = const PrintingViewmodelStateModel(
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
    photoSubmissionResponse: [],
    photosPrintRequest: PhotosPrintRequestModel(
      photos: [],
      autoPrint: false,
      printerName: '',
      transactionId: '',
    ),
    allDefaultPhotoPaperPrints: [],
    allAddonPhotoPaperPrints: [],
    allAddonStickerPrints: [],
    allAddonKeyChainPrints: [],
    allAddonPosterPrints: [],
    pendingDefaultPhotoPaperPrints: [],
    pendingAddonPhotoPaperPrints: [],
    pendingAddonStickerPrints: [],
    pendingAddonKeyChainPrints: [],
    pendingAddonPosterPrints: [],
  );
}

@riverpod
class PhotosPrintViewmodel extends _$PhotosPrintViewmodel {
  @override
  Future<void> build() async {}

  Future<Either<Failure, void>> printPhotos() async {
    state = const AsyncValue.loading();

    final photosPrintRequest =
        ref.read(printingViewmodelProvider.select((v) => v.photosPrintRequest));
    final res = await ref
        .read(printingRepositoryProvider)
        .photosPrint(photosPrintRequest);

    await res.fold(
      (l) async => state = AsyncValue.error(l, StackTrace.current),
      (r) async {
        await _markCompletedPrints(r);
        debugPrint('all printing done');
        state = const AsyncValue.data(null);
      },
    );

    return res;
  }

  Future<void> _markCompletedPrints(List<PrintedPhotoModel> r) async {
    // Remove all photo paper prints from pending and keep the rest because
    // currently the only supported print type for [autoPrint] is photo paper.
    // final photoPrints = ref.read(printingViewmodelProvider.select((v) =>
    //     [...v.allDefaultPhotoPaperPrints, ...v.allAddonPhotoPaperPrints]));
    // for (var e in photoPrints) {
    //   ref
    //       .read(printingViewmodelProvider.notifier)
    //       .removePrintFromPending(e.photoId, e.printType);
    // }

    // final photos = ref.read(
    //     printingViewmodelProvider.select((v) => v.photoSubmissionResponse));

    final transactionId = ref.read(
        printingViewmodelProvider.select((v) => v.transaction.transactionId));

    debugPrint('prints: $r');

    // Mark printed photos as completed
    final printedPhotoPaperPhotos =
        r.where((e) => e.printType == PrintType.photoPaper);

    debugPrint('printedPhotoPaperPhotos: $printedPhotoPaperPhotos');

    for (var e in printedPhotoPaperPhotos) {
      debugPrint('marking ${e.printQueueId} as completed');
      final res = await ref.read(printingRepositoryProvider).completePhotoPrint(
            id: e.printQueueId,
            transactionPhotoId: e.photoId,
            transactionId: transactionId,
            path: e.photoUrl,
          );
      res.fold(
        (l) => debugPrint('[completePhotoPrint] error: $l'),
        (r) {
          debugPrint('successfully marked ${e.printQueueId} as completed');
          debugPrint('removing ${e.printQueueId} from pending');
          ref
              .read(printingViewmodelProvider.notifier)
              .removePrintFromPending(e.photoId, e.printType);
          debugPrint('successfully removed ${e.printQueueId} from pending');
        },
      );
    }
  }
}

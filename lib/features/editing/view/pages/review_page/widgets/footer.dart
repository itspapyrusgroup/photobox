import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/model/photos_submit_response_model.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/http.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/footer_with_2_children.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/editing/model/canvas_upload_and_submission_response_model.dart';
import 'package:papyrusphotobox/features/editing/view/widget/canvas_capturer_dialog.dart';
import 'package:papyrusphotobox/features/editing/view/widget/prev_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';

class Footer extends ConsumerWidget {
  const Footer({super.key});

  void _showSubmitConfirmationDialog(WidgetRef ref) {
    showConfirmationDialog(
      context: ref.context,
      title: 'Sudah yakin?',
      subtitle:
          'Setelah disimpan, hasil edit dikunci dan langsung diproses untuk dicetak.',
      proceedText: 'Ya, simpan',
      cancelText: 'Edit lagi',
      onProceed: (dialogContext) async {
        dialogContext.pop();

        await _uploadCanvas(ref);

        if (!ref.context.mounted) return;

        ref.context.goNamed(AppPaths.choosePrintAddons.path);
      },
      onCancel: (dialogContext) => dialogContext.pop(),
    );
  }

  Future<void> _uploadCanvas(WidgetRef ref) async {
    showCanvasCapturerDialog(context: ref.context);

    final res = await ref
        .read(canvasUploadAndSubmissionViewmodelProvider.notifier)
        .uploadAndSubmitCanvas(ref);

    if (ref.context.mounted) {
      // Dismiss the canvas capturer dialog
      ref.context.pop();
    }

    final isSuccess =
        res.upload.every((e) => e.isRight()) && res.submission.isRight();
    if (isSuccess) {
      await updateTransactionNextStatus(ref, NextStatus.readyToPrint);
      _setupCanvasesToPrint(ref, res);
    } else {
      if (!ref.context.mounted) return;
      showConfirmationDialog(
        context: ref.context,
        barrierDismissible: false,
        title: 'Oops!',
        subtitle: 'Ada yang tidak beres saat menyimpan. Coba lagi ya.',
        proceedText: 'OK',
        onProceed: (dialogContext) => dialogContext.pop(),
      );
    }
  }

  void _setupCanvasesToPrint(
    WidgetRef ref,
    CanvasUploadAndSubmissionResponseModel res,
  ) {
    final photosSubmitResponse = res.submission.fold(
      (l) => null,
      (r) => r
          .map((e) => PhotosSubmitResponseDataModel(
                transactionId: e.transactionId,
                photoId: e.photoId,
                photoUrl: e.photoUrl,
                deviceIp: e.deviceIp,
              ))
          .toList(),
    );
    ref
        .read(orderPrintAddonsViewmodelProvider.notifier)
        .setPhotosSubmitResponse(photosSubmitResponse!);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isUploading =
        ref.watch(canvasUploadAndSubmissionViewmodelProvider).isLoading;
    final printerName =
        ref.watch(configurationsNotifierProvider.select((v) => v.usedPrinter));
    final printerStatus =
        ref.watch(getIsPrinterAvailableProvider(printerName ?? ''));
    final isCheckingPrinter = printerStatus.isLoading;
    final printerAvailable = printerStatus.valueOrNull == true;

    return FooterWith2Children(
      leftChild: PrevButton(currentPath: AppPaths.review.path),
      rightChild: ThemedButton.primary(
        onPressed: isUploading || isCheckingPrinter
            ? null
            : () => _showSubmitConfirmationDialog(ref),
        title: isUploading
            ? 'Menyimpan...'
            : isCheckingPrinter
                ? 'Memeriksa printer...'
                : printerAvailable
                    ? 'Simpan & cetak'
                    : 'Simpan',
        iconBuilder: isUploading
            ? (_, size, color) => SizedBox.square(
                  dimension: size,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: color,
                  ),
                )
            : null,
      ),
    );
  }
}

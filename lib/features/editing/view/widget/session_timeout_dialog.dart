import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/model/photos_submit_response_model.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/http.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/editing/model/canvas_upload_and_submission_response_model.dart';
import 'package:papyrusphotobox/features/editing/view/widget/canvas_capturer_dialog.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';
import 'package:papyrusphotobox/features/order_editing_addons/view/widgets/order_editing_addons_dialog.dart';
import 'package:papyrusphotobox/features/order_editing_addons/viewmodel/order_editing_addons_viewmodel.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';

class SessionTimeoutDialog extends ConsumerWidget {
  const SessionTimeoutDialog({super.key});

  Future<void> _showCompleteSessionConfirmation(WidgetRef ref) async {
    return showConfirmationDialog(
      context: ref.context,
      title: 'Sudah yakin?',
      subtitle: 'Selesaikan sesi edit sekarang?',
      proceedText: 'Ya, selesai',
      onProceed: (dialogContext) async {
        dialogContext.pop();
        await _uploadCanvas(ref);
        if (ref.context.mounted) {
          ref.context.goNamed(AppPaths.choosePrintAddons.path);
        }
      },
      onCancel: (dialogContext) => dialogContext.pop(),
    );
  }

  Future<void> _showRestartSessionConfirmation(WidgetRef ref) async {
    return showConfirmationDialog(
      context: ref.context,
      title: 'Sudah yakin?',
      subtitle: 'Ulangi sesi edit dari awal?',
      proceedText: 'Ya, ulangi',
      onProceed: (dialogContext) async {
        dialogContext.pop();
        ref.context.goNamed(AppPaths.preEditingQrCodeScan.path);
        // Reset editing session
        ref.invalidate(editingViewmodelProvider);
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
        title: 'Ups!',
        subtitle: 'Ada yang tidak beres. Coba lagi ya.',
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
    final canOrderTimerAddon = ref.watch(getEditingTimerAddonsProvider
        .select((v) => (v.valueOrNull?.length ?? 0) > 0));
    final chooseBackgroundStepCompleted = ref.watch(
        editingViewmodelProvider.select((v) => v.isBackgroundPageCompleted));

    return ColoredBox(
      color: Colors.black.withValues(alpha: .2),
      child: ConfirmationDialog(
        title: const Text('Waktu edit habis'),
        content: const Text(
          'Waktu edit kamu sudah habis.\nMau tambah waktu?',
        ),
        actions: [
          if (canOrderTimerAddon) ...[
            ThemedButton.primary(
              onPressed: () => showOrderEditingAddonsDialog(context),
              title: 'Tambah waktu',
            ),
            ThemedButton.secondary(
              onPressed: chooseBackgroundStepCompleted
                  ? () => _showCompleteSessionConfirmation(ref)
                  : () => _showRestartSessionConfirmation(ref),
              title: chooseBackgroundStepCompleted
                  ? 'Selesaikan sesi'
                  : 'Ulangi sesi',
            ),
          ] else
            ThemedButton.primary(
              onPressed: chooseBackgroundStepCompleted
                  ? () => _showCompleteSessionConfirmation(ref)
                  : () => _showRestartSessionConfirmation(ref),
              title: chooseBackgroundStepCompleted
                  ? 'Selesaikan sesi'
                  : 'Ulangi sesi',
            ),
        ],
      ),
    );
  }
}

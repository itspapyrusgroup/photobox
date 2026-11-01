import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

class BypassScanButton extends ConsumerWidget {
  const BypassScanButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ThemedButton.secondary(
      onPressed: () {
        ref
            .read(photoboothWorkflowViewmodelProvider.notifier)
            .setTransaction(const TransactionModel(
              transactionId: '',
              transactionCode: '',
              transactionStatus: TransactionStatus.takePicture,
              customerName: '',
              customerEmail: '',
              customerId: '',
              customerInstagram: '',
              customerPhone: '',
              packageId: 0,
              addonPrints: [],
              defaultPrints: PhotoPrintModel(
                printType: PrintType.photoPaper,
                quantity: 0,
              ),
              branchId: 0,
              serviceSettings: ServiceSettingsModel(
                maxPhotos: 0,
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
            ));

        context.goNamed(AppPaths.photosCapture.path);
      },
      title: 'BYPASS SCAN (dev)',
    );
  }
}

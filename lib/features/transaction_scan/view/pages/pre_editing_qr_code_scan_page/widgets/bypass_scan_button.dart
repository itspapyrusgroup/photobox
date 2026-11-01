import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';

class BypassScanButton extends ConsumerWidget {
  const BypassScanButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ThemedButton.secondary(
      onPressed: () {
        // ref.read(preEditingQrCodeScanViewmodelProvider.notifier)
        //   ..setupPhotoboothWorkflow(const TransactionModel(
        //     branchId: 29,
        //     customerEmail: 'hary.suryanto01@gmail.com',
        //     customerId: 'customer-id',
        //     customerInstagram: '@mirna',
        //     customerName: 'Mirna',
        //     customerPhone: '081234567890',
        //     packageId: 0,
        //     serviceSettings: ServiceSettingsModel(
        //       maxPhotos: 6,
        //       sessionTimeout: 300000,
        //       captureDelay: 1000,
        //       previewTimeout: 10000,
        //       retryLimit: 3,
        //       editablePhotos: 1,
        //       canvasSize: '4R',
        //       editDuration: 10000,
        //       selectLimit: 4,
        //     ),
        //     transactionCode: '123',
        //     transactionId: '123',
        //     transactionStatus: TransactionStatus.takePicture,
        //     photos: [],
        //   ))
        //   ..goToGreeting();
      },
      title: 'BYPASS SCAN (dev)',
    );
  }
}

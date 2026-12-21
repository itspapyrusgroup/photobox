import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/page_header_with_back_button.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';
import 'package:papyrusphotobox/core/widgets/web_configuration_access_button.dart';
import 'package:papyrusphotobox/features/transaction_scan/view/widgets/transaction_qr_scan.dart';

class PrePhotosCaptureQrCodeScanPage extends ConsumerStatefulWidget {
  const PrePhotosCaptureQrCodeScanPage({
    super.key,
    this.transactionCode,
  });

  final String? transactionCode;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PrePhotosCaptureQrCodeScanPageState();
}

class _PrePhotosCaptureQrCodeScanPageState
    extends ConsumerState<PrePhotosCaptureQrCodeScanPage> {
  @override
  Widget build(BuildContext context) {
    final directOrder = ref.watch(deviceConfigurationsNotifierProvider
        .select((v) => v.serviceType?.directOrder == true));

    return Stack(
      children: [
        Positioned.fill(
          child: PageWrapper(
            padding: const EdgeInsets.symmetric(vertical: 30).h,
            child: Stack(
              children: [
                // Potongan kertas yang melayang pelan di tepi layar (dekorasi layar awal booth).
                const Positioned.fill(child: FloatingScraps()),
                Column(
                  spacing: 30.h,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (directOrder) const PageHeaderWithBackButton(),
                    Expanded(
                      child: Center(
                        child: TransactionQrScan(
                          transactionCode: widget.transactionCode,
                          transactionStatus: TransactionStatus.takePicture,
                          onTransactionStatusFound: (transaction) => ref
                              .read(photoboothWorkflowViewmodelProvider.notifier)
                              .setTransaction(transaction),
                          onStartSessionButtonPressed: () =>
                              context.goNamed(AppPaths.photosCapture.path),
                          onBackButtonPressed: directOrder
                              ? () =>
                                  context.goNamed(AppPaths.customerHome.path)
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (isWebPlatform)
          const Positioned(
            top: 0,
            right: 0,
            child: WebConfigurationAccessButton(),
          ),
      ],
    );
  }
}

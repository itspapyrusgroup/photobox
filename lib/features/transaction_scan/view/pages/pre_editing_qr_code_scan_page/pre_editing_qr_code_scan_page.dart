import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/model/transaction_model.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/page_header_with_back_button.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/customer_home/model/home_theme.dart';
import 'package:papyrusphotobox/features/customer_home/view/widgets/home_theme_images_overlay.dart';
import 'package:papyrusphotobox/features/transaction_scan/view/widgets/transaction_qr_scan.dart';

class PreEditingQrCodeScanPage extends ConsumerWidget {
  const PreEditingQrCodeScanPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final branchId = ref.watch(
      branchNotifierProvider.select((branch) => branch?.branchId ?? 0),
    );
    final backgroundColor =
        ref.watch(homeThemeProvider(branchId)).valueOrNull?.apiBackground;

    return PageWrapper(
      backgroundColor: backgroundColor,
      overlay: const HomeThemeImagesOverlay(),
      padding: const EdgeInsets.symmetric(vertical: 30).h,
      child: Column(
        spacing: 30.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PageHeaderWithBackButton(),
          Expanded(
            child: Center(
              child: TransactionQrScan(
                transactionStatus: TransactionStatus.editPhoto,
                onTransactionStatusFound: (transaction) => ref
                    .read(photoboothWorkflowViewmodelProvider.notifier)
                    .setTransaction(transaction),
                onStartSessionButtonPressed: () =>
                    context.goNamed(AppPaths.choosePhotos.path),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

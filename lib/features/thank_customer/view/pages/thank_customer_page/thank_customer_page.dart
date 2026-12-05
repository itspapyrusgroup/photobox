import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';
import 'package:papyrusphotobox/features/order_editing_addons/viewmodel/order_editing_addons_viewmodel.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/cloud_capture_upload.dart';
import 'package:papyrusphotobox/features/photos_capture/viewmodel/photos_capture_viewmodel.dart';

class ThankCustomerPage extends ConsumerStatefulWidget {
  const ThankCustomerPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ThankCustomerPageState();
}

class _ThankCustomerPageState extends ConsumerState<ThankCustomerPage> {
  Timer? _timer;
  int _seconds = 30;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() => _seconds--);
      } else {
        _onTimeIsUp();
      }
    });
  }

  Future<void> _onTimeIsUp() async {
    _timer?.cancel();

    // Jangan mereset sesi selagi foto masih diunggah ke cloud; bila akhirnya gagal, tetap di layar ini
    // dan tampilkan tombol "Coba lagi" agar foto pelanggan tidak hilang diam-diam.
    final pending = pendingCloudUpload;
    if (pending != null) await pending;
    if (!mounted) return;
    if (ref.read(cloudUploadFailureProvider) != null) return;

    // Invalidate viewmodels
    ref.invalidate(orderViewmodelProvider);
    ref.invalidate(orderEditingAddonsViewmodelProvider);
    ref.invalidate(orderPrintAddonsViewmodelProvider);
    ref.invalidate(photoboothWorkflowViewmodelProvider);
    ref.invalidate(photosCaptureViewmodelProvider);
    ref.invalidate(editingViewmodelProvider);
    ref.invalidate(photoDownloadViewmodelProvider);
    ref.invalidate(photoSubmissionViewmodelProvider);
    ref.invalidate(canvasUploadAndSubmissionViewmodelProvider);

    if (mounted) {
      context.goNamed(AppPaths.customerHome.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final customerName = ref.watch(photoboothWorkflowViewmodelProvider
        .select((v) => v.transaction.customerName));

    final uploadFailure = ref.watch(cloudUploadFailureProvider);

    return PageWrapper(
      padding: const EdgeInsets.all(85).h,
      child: Column(
        spacing: 30.h,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "We're delighted to have you as a customer.\nThank you for your order,",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFFf48395),
              fontSize: 40.h,
              fontWeight: FontWeight.w700,
              shadows: textShadow,
            ),
          ),
          Text(
            customerName,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFFBA94DD),
              fontSize: 96.h,
              fontWeight: FontWeight.w700,
              height: 90 / 96,
              shadows: textShadow,
            ),
          ),
          if (uploadFailure != null) ...[
            Text(
              'Photos could not be uploaded: ${uploadFailure.message}\nPlease call the operator.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.red.shade700,
                fontSize: 24.h,
                fontWeight: FontWeight.w600,
              ),
            ),
            ThemedButton.primary(
              onPressed: () {
                unawaited(startBackgroundCloudUpload(
                  ProviderScope.containerOf(context, listen: false),
                  transactionCode: uploadFailure.transactionCode,
                  transactionId: uploadFailure.transactionId,
                  localPaths: uploadFailure.localPaths,
                ));
                _onTimeIsUp();
              },
              title: 'TRY AGAIN',
            ),
            // Jalan keluar bila tetap gagal: foto tetap ada di PC ini dan status transaksi tidak diubah.
            ThemedButton.secondary(
              onPressed: () {
                ref.read(cloudUploadFailureProvider.notifier).state = null;
                _onTimeIsUp();
              },
              title: 'CLOSE',
            ),
          ] else
            ThemedButton.primary(
              onPressed: _onTimeIsUp,
              title: 'OK ($_seconds)',
            ),
        ],
      ),
    );
  }
}

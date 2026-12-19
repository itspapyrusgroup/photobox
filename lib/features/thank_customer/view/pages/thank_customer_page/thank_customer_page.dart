import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/utils/platform.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/studio/motion.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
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
    final (customerName, transactionCode) = ref.watch(
        photoboothWorkflowViewmodelProvider.select((v) =>
            (v.transaction.customerName, v.transaction.transactionCode)));
    final firstName = customerName.trim().split(' ').first;

    final uploadFailure = ref.watch(cloudUploadFailureProvider);

    // Booth (desktop) selesai memotret -> lanjut edit di tablet. Tab selesai edit -> cetakan di kasir.
    final steps = isCustomerPlatform
        ? const [
            'Cetakan fisik diambil di kasir. Sebutkan kode di atas.',
            'Link soft file dikirim ke WhatsApp kamu.',
          ]
        : const [
            'Pergi ke tablet editing.',
            'Pilih "Edit sekarang", masukkan kode yang sama.',
            'Fotomu langsung muncul, siap dihias.',
          ];
    const stepColors = [
      StudioColors.pink,
      StudioColors.lilac,
      StudioColors.mint,
    ];

    return Stack(
      fit: StackFit.expand,
      children: [
        _page(firstName, transactionCode, uploadFailure, steps, stepColors),
        // Perayaan: potongan kertas jatuh sekali (dilewati bila sistem meminta animasi dikurangi).
        const Positioned.fill(child: PaperConfetti()),
      ],
    );
  }

  Widget _page(
    String firstName,
    String transactionCode,
    CloudUploadFailure? uploadFailure,
    List<String> steps,
    List<Color> stepColors,
  ) {
    return PageWrapper(
      padding: const EdgeInsets.symmetric(horizontal: 85, vertical: 50).h,
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            spacing: 26.h,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              EntranceAnimation(
                fromScale: 0.9,
                child: Text(
                  firstName.isEmpty
                      ? 'Terima kasih!'
                      : 'Terima kasih, $firstName!',
                  textAlign: TextAlign.center,
                  style: StudioText.display(76.h),
                ),
              ),
              if (transactionCode.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 44,
                    vertical: 22,
                  ).h,
                  decoration: BoxDecoration(
                    color: StudioColors.paper,
                    border: Border.all(color: StudioColors.ink, width: 2.h),
                    borderRadius: BorderRadius.circular(10.h),
                  ),
                  child: Column(
                    spacing: 6.h,
                    children: [
                      Text('KODE TRANSAKSI', style: StudioText.eyebrow(14.h)),
                      Text(
                        transactionCode,
                        style: TextStyle(
                          color: StudioColors.ink,
                          fontSize: 52.h,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2.h,
                        ),
                      ),
                    ],
                  ),
                ),
              Column(
                spacing: 12.h,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final (i, step) in steps.indexed)
                    EntranceAnimation(
                      delay: Duration(milliseconds: 350 + 180 * i),
                      child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 16.h,
                      children: [
                        Container(
                          width: 46.h,
                          height: 46.h,
                          alignment: Alignment.center,
                          color: stepColors[i % stepColors.length],
                          child: Text('${i + 1}',
                              style: StudioText.display(26.h)),
                        ),
                        Flexible(
                          child: Text(
                          step,
                          style: StudioText.body(
                            22.h,
                            weight: FontWeight.w700,
                            color: StudioColors.ink,
                          ),
                        ),
                        ),
                      ],
                    ),
                    ),
                ],
              ),
              if (uploadFailure != null) ...[
                Text(
                  'Foto belum berhasil diunggah: ${uploadFailure.message}\nMohon panggil petugas.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.red.shade700,
                    fontSize: 22.h,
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
                  title: 'Coba lagi',
                ),
                // Jalan keluar bila tetap gagal: foto tetap ada di PC ini dan status transaksi tidak diubah.
                ThemedButton.secondary(
                  onPressed: () {
                    ref.read(cloudUploadFailureProvider.notifier).state = null;
                    _onTimeIsUp();
                  },
                  title: 'Tutup',
                ),
              ] else
                ThemedButton.primary(
                  onPressed: _onTimeIsUp,
                  title: 'Selesai ($_seconds)',
                ),
            ],
          ),
        ),
      ),
    );
  }
}

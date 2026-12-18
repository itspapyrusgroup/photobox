import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/providers/branch_notifier.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
import 'package:papyrusphotobox/features/order/view/pages/order_package_status_page/order_package_status_page.dart';

/// Status pesanan setelah pembayaran online. Saat lunas, kode transaksi ditampilkan besar beserta langkah berikutnya
/// (konsep "Studio Kertas": "Yuk ke booth").
class OnlinePaymentBody extends ConsumerWidget {
  const OnlinePaymentBody({
    super.key,
    required this.status,
    this.transactionCode,
  });

  final OrderPackageStatusPageStatus status;
  final String? transactionCode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rawMethod = ref
        .watch(branchNotifierProvider.select((v) => v?.notificationMethods))
        ?.toLowerCase();
    final notifMethod = switch (rawMethod) {
      null || '' => 'WhatsApp',
      final String m when m.contains('whatsapp') || m == 'wa' => 'WhatsApp',
      final String m when m.contains('email') => 'email',
      final String m => m,
    };

    final title = switch (status) {
      OrderPackageStatusPageStatus.pending => 'Pesanan dibuat!',
      OrderPackageStatusPageStatus.paid => 'Lunas! Yuk ke booth.',
      OrderPackageStatusPageStatus.failed => 'Pesanan gagal',
    };
    final subtitle = switch (status) {
      OrderPackageStatusPageStatus.pending =>
        'Info pembayaran sudah dikirim ke $notifMethod kamu. Cek sekarang ya.',
      OrderPackageStatusPageStatus.paid =>
        'Kode transaksi sudah dikirim ke $notifMethod kamu. Ketik kode ini di booth, atau tunjukkan QR dari pesan tersebut ke kamera booth.',
      OrderPackageStatusPageStatus.failed =>
        'Pembayaran tidak berhasil. Silakan buat pesanan baru.',
    };
    final code = transactionCode?.trim() ?? '';

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 900.h),
      child: Column(
        spacing: 26.h,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (status == OrderPackageStatusPageStatus.paid)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10).h,
              decoration: BoxDecoration(
                color: StudioColors.mint,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 8.h,
                children: [
                  Icon(Icons.check_rounded, size: 22.h, color: StudioColors.ink),
                  Text(
                    'Pembayaran berhasil',
                    style: StudioText.body(
                      18.h,
                      weight: FontWeight.w800,
                      color: StudioColors.ink,
                    ),
                  ),
                ],
              ),
            ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: StudioText.display(68.h),
          ),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: StudioText.body(22.h),
          ),
          if (status == OrderPackageStatusPageStatus.paid && code.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24).h,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: StudioColors.ink, width: 2.h),
                borderRadius: BorderRadius.circular(10.h),
              ),
              child: Column(
                spacing: 6.h,
                children: [
                  Text('KODE TRANSAKSI', style: StudioText.eyebrow(14.h)),
                  Text(
                    code,
                    style: TextStyle(
                      color: StudioColors.ink,
                      fontSize: 56.h,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2.h,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

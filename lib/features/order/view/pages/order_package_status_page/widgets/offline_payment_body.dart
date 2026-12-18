import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/studio/studio_text.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';
import 'package:qr_flutter/qr_flutter.dart';

class OfflinePaymentBody extends ConsumerWidget {
  const OfflinePaymentBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (total, invoice) = ref.watch(orderViewmodelProvider
        .select((v) => (v.order.total, v.orderPaymentInvoice)));

    if (invoice == null) {
      return const ErrorMessage(message: 'Tagihan tidak ditemukan.');
    }

    return Row(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: Column(
            spacing: 30.h,
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Bayar di kasir',
                textAlign: TextAlign.start,
                style: StudioText.display(52.h),
              ),
              Text(
                'Tunjukkan QR dan kode transaksi ini ke kasir untuk menyelesaikan pembayaran.\n\nSetelah lunas, kode untuk masuk booth dikirim ke WhatsApp kamu.',
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: MyColors.mineSharft,
                  fontSize: 20.h,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(30).h,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black54, width: 4.h),
            borderRadius: BorderRadius.circular(10).h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              QrImageView(
                data: invoice.referenceId,
                version: QrVersions.auto,
                size: 400.h,
                backgroundColor: Colors.white,
                errorStateBuilder: (_, __) => const ErrorMessage(
                  message: 'QR tidak bisa ditampilkan.',
                ),
                constrainErrorBounds: true,
              ),
              SizedBox(height: 30.h),
              Text(
                'Kode transaksi',
                style: TextStyle(
                  color: MyColors.mineSharft,
                  fontSize: 20.h,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                invoice.referenceId,
                style: TextStyle(
                  color: MyColors.raisiniBlack,
                  fontSize: 24.h,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2.h,
                ),
              ),
              SizedBox(height: 30.h),
              Text(
                'Total',
                style: TextStyle(
                  color: MyColors.mineSharft,
                  fontSize: 20.h,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                total.toIdr,
                style: TextStyle(
                  color: MyColors.raisiniBlack,
                  fontSize: 24.h,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2.h,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

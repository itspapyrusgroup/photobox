import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/shadows.dart';
import 'package:papyrusphotobox/core/utils/utils.dart';
import 'package:papyrusphotobox/core/widgets/error_message.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/repositories/order_print_addons_repository.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrisForPayment extends ConsumerStatefulWidget {
  const QrisForPayment({
    super.key,
    required this.referenceId,
    required this.qrString,
    required this.total,
    this.onPaymentStatusUpdated,
    this.onRetryPressed,
    this.onCancelPressed,
  });

  final String referenceId;
  final String qrString;
  final int total;
  final void Function(PaymentStatus status)? onPaymentStatusUpdated;
  final void Function()? onRetryPressed;
  final void Function()? onCancelPressed;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _QrisForPaymentState();
}

class _QrisForPaymentState extends ConsumerState<QrisForPayment> {
  final _maxTimerSeconds = 5 * 60;
  final _maxIntervalSeconds = 10;

  late int _remainingSeconds = _maxTimerSeconds;
  late int _fetchIntervalSeconds = _maxIntervalSeconds;
  Timer? _countdownTimer;
  Timer? _fetchTimer;

  bool _isTimeUp = false;

  @override
  void initState() {
    super.initState();
    _startCountdownTimer();
    _startFetchTimer();
  }

  @override
  void dispose() {
    _stopTimers();
    super.dispose();
  }

  void _startCountdownTimer() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          _countdownTimer?.cancel();
          setState(() => _isTimeUp = true);
        }
      });
    });
  }

  void _startFetchTimer() {
    _fetchTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds <= 0) {
          _fetchTimer?.cancel();
          return;
        }

        if (_fetchIntervalSeconds > 0) {
          _fetchIntervalSeconds--;
        } else {
          _fetchIntervalSeconds = 10;
          _fetch();
        }
      });
    });
  }

  Future<void> _fetch() async {
    final status = await ref.refresh(
      getPaymentStatusProvider(widget.referenceId).future,
    );

    debugPrint('payment status: $status');

    widget.onPaymentStatusUpdated?.call(status);

    if (status == PaymentStatus.PAID) {
      _stopTimers();
      return;
    }

    setState(() => _fetchIntervalSeconds = _maxIntervalSeconds);
  }

  void _stopTimers() {
    _countdownTimer?.cancel();
    _fetchTimer?.cancel();
  }

  void _retry() => widget.onRetryPressed?.call();
  void _cancel() => widget.onCancelPressed?.call();

  @override
  Widget build(BuildContext context) {
    final paymentStatus = ref.watch(
      getPaymentStatusProvider(widget.referenceId),
    );

    if (_isTimeUp) {
      return Column(
        spacing: 30.h,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const ErrorMessage(
            message: 'QRIS kedaluwarsa. Tekan Coba lagi untuk membuat QR baru.',
          ),
          ThemedButton.primary(onPressed: _retry, title: 'Coba lagi'),
          ThemedButton.secondary(onPressed: _cancel, title: 'Batal'),
        ],
      );
    }

    return Row(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Scan untuk bayar',
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: const Color(0xFFf48395),
                  fontSize: 40.h,
                  fontWeight: FontWeight.w700,
                  shadows: textShadow,
                ),
              ),
              SizedBox(height: 30.h),
              Text(
                'Buka m-banking atau e-wallet apa saja, scan QRIS ini, lalu selesaikan pembayaran.',
                textAlign: TextAlign.start,
                style: TextStyle(
                  color: MyColors.mineSharft,
                  fontSize: 20.h,
                  fontWeight: FontWeight.w500,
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
                widget.total.toIdr,
                style: TextStyle(
                  color: MyColors.raisiniBlack,
                  fontSize: 24.h,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2.h,
                ),
              ),
              SizedBox(height: 30.h),
              ThemedButton.primary(
                onPressed: paymentStatus.isLoading || _remainingSeconds <= 0
                    ? null
                    : _fetch,
                title: 'Cek pembayaran ($_fetchIntervalSeconds)',
              ),
              SizedBox(height: 15.h),
              ThemedButton.secondary(
                onPressed: _cancel,
                title: 'Batal',
              ),
            ],
          ),
        ),
        Expanded(
          child: Column(
            spacing: 30.h,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30).h,
                child: QrImageView(
                  data: widget.qrString,
                  version: QrVersions.auto,
                  errorStateBuilder: (context, error) => const ErrorMessage(
                    message: 'QR tidak bisa ditampilkan.',
                  ),
                  constrainErrorBounds: true,
                ),
              ),
              Text(
                formatTime(_remainingSeconds),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF5F5F5F),
                  fontSize: 24.h,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

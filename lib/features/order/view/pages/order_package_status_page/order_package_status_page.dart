import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/providers/device_configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order/view/pages/order_package_status_page/widgets/offline_payment_body.dart';
import 'package:papyrusphotobox/features/order/view/pages/order_package_status_page/widgets/online_payment_body.dart';
import 'package:papyrusphotobox/features/order/viewmodel/order_viewmodel.dart';

enum OrderPackageStatusPageStatus { pending, paid, failed }

class OrderPackageStatusPage extends ConsumerStatefulWidget {
  const OrderPackageStatusPage({
    super.key,
    required this.status,
    this.isOffline = false,
    this.transactionCode,
  });

  final OrderPackageStatusPageStatus status;
  final bool isOffline;

  /// Kode transaksi yang sudah lunas (ditampilkan besar agar pelanggan tahu kode untuk booth).
  final String? transactionCode;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _OrderPackageStatusPageState();
}

class _OrderPackageStatusPageState
    extends ConsumerState<OrderPackageStatusPage> {
  String nextPagePath = AppPaths.customerHome.path;

  Timer? _timer;
  int _seconds = 60;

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

  void _onTimeIsUp() {
    _timer?.cancel();
    if (mounted) {
      context.goNamed(nextPagePath);
      ref.invalidate(orderViewmodelProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      deviceConfigurationsNotifierProvider
          .select((v) => v.serviceType?.directOrder == true),
      (_, directOrder) {
        if (widget.status == OrderPackageStatusPageStatus.paid && directOrder) {
          setState(() => nextPagePath = AppPaths.photosCapture.path);
        }
      },
    );

    return PageWrapper(
      padding: const EdgeInsets.symmetric(horizontal: 30).h,
      child: Column(
        spacing: 30.h,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (widget.isOffline)
            SizedBox(
              width: 1000.h,
              child: const OfflinePaymentBody(),
            )
          else
            OnlinePaymentBody(
              status: widget.status,
              transactionCode: widget.transactionCode,
            ),
          ThemedButton.primary(
            onPressed: _onTimeIsUp,
            title: 'Selesai ($_seconds)',
          ),
        ],
      ),
    );
  }
}

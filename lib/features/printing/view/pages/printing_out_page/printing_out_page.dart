import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/printing/view/pages/printing_out_page/widgets/printing_done.dart';
import 'package:papyrusphotobox/features/printing/view/pages/printing_out_page/widgets/printing_pending.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';

class PrintingOutPage extends ConsumerStatefulWidget {
  const PrintingOutPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _PrintingOutPageState();
}

class _PrintingOutPageState extends ConsumerState<PrintingOutPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(milliseconds: 100));
      await _checkPrinterAvailability();
    });
  }

  Future<void> _checkPrinterAvailability() async {
    final printerName =
        ref.read(configurationsNotifierProvider.select((v) => v.usedPrinter));
    await ref.read(getIsPrinterAvailableProvider(printerName ?? '').future);
  }

  @override
  Widget build(BuildContext context) {
    final printerName =
        ref.watch(configurationsNotifierProvider.select((v) => v.usedPrinter));
    final provider = getIsPrinterAvailableProvider(printerName ?? '');

    return PageWrapper(
      padding: const EdgeInsets.symmetric(vertical: 85).h,
      child: Center(
        child: AsyncValueWidget(
          value: ref.watch(provider),
          refreshAction: () {
            ref.invalidate(provider);
            _checkPrinterAvailability();
          },
          skipLoadingOnRefresh: false,
          error: (_, __, ___) => const _CautionRedirect(),
          data: (isConnected) {
            if (isConnected) return const _PrintingProcess();
            return const _CautionRedirect();
          },
        ),
      ),
    );
  }
}

class _CautionRedirect extends StatefulWidget {
  const _CautionRedirect();

  @override
  State<_CautionRedirect> createState() => _CautionRedirectState();
}

class _CautionRedirectState extends State<_CautionRedirect> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.goNamed(AppPaths.printingInstruction.path);
    });
  }

  @override
  Widget build(BuildContext context) => const FullscreenProgressIndicator();
}

class _PrintingProcess extends ConsumerStatefulWidget {
  const _PrintingProcess();

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      __PrintingProcessState();
}

class __PrintingProcessState extends ConsumerState<_PrintingProcess> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(milliseconds: 100));
      await _print();
    });
  }

  Future<void> _print() async {
    final res =
        await ref.read(photosPrintViewmodelProvider.notifier).printPhotos();
    res.fold(
      (l) => showConfirmationDialog(
        context: ref.context,
        barrierDismissible: false,
        title: 'Uhh ohh!',
        subtitle:
            'There was an error printing your photos. Please try again. $l.',
        proceedText: 'RETRY',
        cancelText: 'PRINT VIA CASHIER',
        onProceed: (dialogContext) {
          dialogContext.pop();
          _print();
        },
        onCancel: (dialogContext) {
          dialogContext.pop();
          ref.context.goNamed(AppPaths.printingInstruction.path);
        },
      ),
      (r) => null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = photosPrintViewmodelProvider;

    return AsyncValueWidget(
      value: ref.watch(provider),
      refreshAction: () {
        ref.invalidate(provider);
        _print();
      },
      skipLoadingOnRefresh: false,
      loading: (defaultWidget) => SizedBox(
        height: 600.h,
        child: const PrintingPending(),
      ),
      data: (data) => const PrintingDone(),
    );
  }
}

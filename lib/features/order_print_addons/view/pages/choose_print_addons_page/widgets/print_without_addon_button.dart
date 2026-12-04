import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';

class PrintWithoutAddonButton extends ConsumerWidget {
  const PrintWithoutAddonButton({super.key});

  Future<void> _setupPrinting(WidgetRef ref,
      {required bool printerAvailable}) async {
    final orderPrintAddons = ref.read(orderPrintAddonsViewmodelProvider);
    ref.read(printingViewmodelProvider.notifier)
      ..setPhotoSubmissionResponse(orderPrintAddons.photoSubmissionResponse!)
      ..setPhotosPrintRequest(orderPrintAddons.transactionPhotosPrint);

    // Tanpa printer: catat antrean cetak agar muncul di Print Queue Management.
    if (!printerAvailable) await queuePrintsForOperator(ref);
    if (!ref.context.mounted) return;

    ref.context.goNamed(printerAvailable
        ? AppPaths.printingOut.path
        : AppPaths.printingInstruction.path);
  }

  Future<void> _printNow(WidgetRef ref) async {
    final shouldPrint = await showConfirmationDialog(
      context: ref.context,
      title: 'Coution!',
      subtitle:
          'Are you sure you want to start printing your edits without add-ons?',
      proceedText: 'YES',
      onProceed: (dialogContext) => dialogContext.pop(true),
      onCancel: (dialogContext) => dialogContext.pop(false),
    );

    if ((shouldPrint ?? false) && ref.context.mounted) {
      _setupPrinting(ref, printerAvailable: true);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final printerName =
        ref.watch(configurationsNotifierProvider.select((v) => v.usedPrinter));
    final printerStatus =
        ref.watch(getIsPrinterAvailableProvider(printerName ?? ''));
    final isCheckingPrinter = printerStatus.isLoading;
    final printerAvailable = printerStatus.valueOrNull == true;

    return ThemedButton.secondary(
      onPressed: isCheckingPrinter
          ? null
          : printerAvailable
              ? () => _printNow(ref)
              : () => _setupPrinting(ref, printerAvailable: false),
      title: isCheckingPrinter
          ? 'CHECKING PRINTER...'
          : printerAvailable
              ? 'PRINT NOW'
              : 'SAVE',
    );
  }
}

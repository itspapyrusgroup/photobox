import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';

class SubmitButton extends ConsumerWidget {
  const SubmitButton({super.key});

  void _onPressed(WidgetRef ref, {required bool printerAvailable}) {
    if (!printerAvailable) {
      _setupPrinting(ref, printerAvailable: false);
      return;
    }

    showConfirmationDialog(
      context: ref.context,
      title: 'Coution!',
      subtitle: 'Are you sure you want to print now?',
      proceedText: 'PRINT NOW',
      onProceed: (dialogContext) {
        dialogContext.pop();
        _setupPrinting(ref, printerAvailable: true);
      },
      onCancel: (dialogContext) => dialogContext.pop(),
    );
  }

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final printerName =
        ref.watch(configurationsNotifierProvider.select((v) => v.usedPrinter));
    final printerStatus =
        ref.watch(getIsPrinterAvailableProvider(printerName ?? ''));
    final isCheckingPrinter = printerStatus.isLoading;
    final printerAvailable = printerStatus.valueOrNull == true;
    final isAllAddonsApplied = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.isAllAddonsApplied));
    final canProceed = isAllAddonsApplied && !isCheckingPrinter;

    return ThemedButton.primary(
      title: isCheckingPrinter
          ? 'CHECKING PRINTER...'
          : printerAvailable
              ? 'SAVE'
              : 'SAVE',
      onPressed: canProceed
          ? () => _onPressed(ref, printerAvailable: printerAvailable)
          : null,
    );
  }
}

// class SubmitButton extends ConsumerWidget {
//   const SubmitButton({super.key});

//   void _onPressed(WidgetRef ref) {
//     showConfirmationDialog(
//       context: ref.context,
//       title: 'Coution!',
//       subtitle: 'Are you sure you want to print your canvases?',
//       proceedText: 'YES',
//       onProceed: (dialogContext) {
//         dialogContext.pop();
//         _print(ref);
//       },
//       onCancel: (dialogContext) => dialogContext.pop(),
//     );
//   }

//   Future<void> _print(WidgetRef ref) async {
//     final res = await ref.read(photosPrintViewmodelProvider.notifier).print();
//     res.fold(
//       (l) => showConfirmationDialog(
//         context: ref.context,
//         title: 'Uhh ohh!',
//         subtitle: l.message,
//         proceedText: 'RETRY',
//         onProceed: (dialogContext) => dialogContext.pop(),
//       ),
//       (r) {
//         if (ref.context.mounted) {
//           ref.context.go(AppPaths.printingOut.path);
//         }
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final isAllAddonsApplied = ref.watch(
//         orderPrintAddonsViewmodelProvider.select((v) => v.isAllAddonsApplied));
//     final isLoading =
//         ref.watch(photosPrintViewmodelProvider.select((v) => v.isLoading));
//     final canProceed = isAllAddonsApplied && !isLoading;

//     return ThemedButton.primary(
//       title: isLoading ? 'SAVING...' : 'SAVE',
//       onPressed: canProceed ? () => _onPressed(ref) : null,
//     );
//   }
// }

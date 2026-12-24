import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/providers/configurations_notifier.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';

class SubmitButton extends ConsumerStatefulWidget {
  const SubmitButton({super.key});

  @override
  ConsumerState<SubmitButton> createState() => _SubmitButtonState();
}

class _SubmitButtonState extends ConsumerState<SubmitButton> {
  bool _isSettingUpPrinting = false;

  void _onPressed({required bool printerAvailable}) {
    if (_isSettingUpPrinting) return;
    if (!printerAvailable) {
      _setupPrinting(printerAvailable: false);
      return;
    }

    showConfirmationDialog(
      context: context,
      title: 'Sudah yakin?',
      subtitle: 'Cetak sekarang?',
      proceedText: 'Cetak sekarang',
      onProceed: (dialogContext) async {
        dialogContext.pop();
        await _setupPrinting(printerAvailable: true);
      },
      onCancel: (dialogContext) => dialogContext.pop(),
    );
  }

  Future<void> _setupPrinting({required bool printerAvailable}) async {
    setState(() => _isSettingUpPrinting = true);
    try {
      final orderPrintAddons = ref.read(orderPrintAddonsViewmodelProvider);
      ref.read(printingViewmodelProvider.notifier)
        ..setPhotoSubmissionResponse(orderPrintAddons.photoSubmissionResponse!)
        ..setPhotosPrintRequest(orderPrintAddons.transactionPhotosPrint);

      // Tanpa printer: catat antrean cetak agar muncul di Print Queue Management.
      if (!printerAvailable) await queuePrintsForOperator(ref);
      if (!mounted) return;

      context.goNamed(printerAvailable
          ? AppPaths.printingOut.path
          : AppPaths.printingInstruction.path);
    } finally {
      if (mounted) setState(() => _isSettingUpPrinting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final printerName =
        ref.watch(configurationsNotifierProvider.select((v) => v.usedPrinter));
    final printerStatus =
        ref.watch(getIsPrinterAvailableProvider(printerName ?? ''));
    final isCheckingPrinter = printerStatus.isLoading;
    final printerAvailable = printerStatus.valueOrNull == true;
    final isAllAddonsApplied = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.isAllAddonsApplied));
    final canProceed =
        isAllAddonsApplied && !isCheckingPrinter && !_isSettingUpPrinting;

    return ThemedButton.primary(
      title: _isSettingUpPrinting
          ? 'Menyimpan...'
          : isCheckingPrinter
              ? 'Memeriksa printer...'
              : 'Simpan',
      iconBuilder: _isSettingUpPrinting
          ? (_, size, color) => SizedBox.square(
                dimension: size,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: color,
                ),
              )
          : null,
      iconAlignment: IconAlignment.start,
      onPressed: canProceed
          ? () => _onPressed(printerAvailable: printerAvailable)
          : null,
    );
  }
}

// class SubmitButton extends ConsumerWidget {
//   const SubmitButton({super.key});

//   void _onPressed(WidgetRef ref) {
//     showConfirmationDialog(
//       context: ref.context,
//       title: 'Sudah yakin?',
//       subtitle: 'Are you sure you want to print your canvases?',
//       proceedText: 'Ya',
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
//         title: 'Ups!',
//         subtitle: l.message,
//         proceedText: 'Coba lagi',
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
//       title: isLoading ? 'SAVING...' : 'Simpan',
//       onPressed: canProceed ? () => _onPressed(ref) : null,
//     );
//   }
// }

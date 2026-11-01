import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/widgets/confirmation_dialog.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/order_print_addons/viewmodel/order_print_addons_viewmodel.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';

class SubmitButton extends ConsumerWidget {
  const SubmitButton({super.key});

  void _onPressed(WidgetRef ref) {
    showConfirmationDialog(
      context: ref.context,
      title: 'Coution!',
      subtitle: 'Are you sure you want to print now?',
      proceedText: 'PRINT NOW',
      onProceed: (dialogContext) {
        dialogContext.pop();
        _setupPrinting(ref);
      },
      onCancel: (dialogContext) => dialogContext.pop(),
    );
  }

  void _setupPrinting(WidgetRef ref) {
    final orderPrintAddons = ref.read(orderPrintAddonsViewmodelProvider);
    ref.read(printingViewmodelProvider.notifier)
      ..setPhotoSubmissionResponse(orderPrintAddons.photoSubmissionResponse!)
      ..setPhotosPrintRequest(orderPrintAddons.transactionPhotosPrint);

    ref.context.go(AppPaths.printingOut.path);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAllAddonsApplied = ref.watch(
        orderPrintAddonsViewmodelProvider.select((v) => v.isAllAddonsApplied));
    final canProceed = isAllAddonsApplied;

    return ThemedButton.primary(
      title: 'SAVE',
      onPressed: canProceed ? () => _onPressed(ref) : null,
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

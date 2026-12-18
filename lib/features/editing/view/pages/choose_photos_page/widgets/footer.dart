import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/routes/app_paths.dart';
import 'package:papyrusphotobox/core/viewmodel/photobooth_workflow_viewmodel.dart';
import 'package:papyrusphotobox/core/widgets/footer_with_2_children.dart';
import 'package:papyrusphotobox/features/editing/view/widget/next_button.dart';
import 'package:papyrusphotobox/features/editing/view/widget/photo_submission_dialog.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class Footer extends ConsumerWidget {
  const Footer({super.key});

  Future<bool> _submitPhotos(WidgetRef ref) async {
    final isSubmitSuccess = await showPhotoSubmissionDialog(ref.context);
    return isSubmitSuccess;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectLimit = ref.watch(photoboothWorkflowViewmodelProvider
        .select((v) => v.transaction.serviceSettings.selectLimit));
    final selectedPhotosCount = ref.watch(
        editingViewmodelProvider.select((v) => v.selectedPhotoIndexes.length));
    final isSubmitting = ref.watch(photoSubmissionViewmodelProvider).isLoading;

    final canProceed =
        (selectedPhotosCount > 0 && selectedPhotosCount <= selectLimit) &&
            !isSubmitting;

    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 0, 30, 30).h,
      child: FooterWith2Children(
        leftChild: Text(
          selectedPhotosCount < selectLimit
              ? 'Dipilih $selectedPhotosCount dari $selectLimit · pilih ${selectLimit - selectedPhotosCount} lagi'
              : 'Dipilih $selectedPhotosCount dari $selectLimit · siap lanjut',
          style: TextStyle(
            color: MyColors.mineSharft,
            fontSize: 20.h,
            fontWeight: FontWeight.w700,
          ),
        ),
        rightChild: NextButton(
          currentPath: AppPaths.choosePhotos.path,
          enabled: canProceed,
          onPressedBeforeProceed: () => _submitPhotos(ref),
        ),
      ),
    );
  }
}

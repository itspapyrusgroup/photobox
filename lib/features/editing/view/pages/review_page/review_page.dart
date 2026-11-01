import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/widgets/canvas_view.dart';
import 'package:papyrusphotobox/core/widgets/editor_header.dart';
import 'package:papyrusphotobox/core/widgets/page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/view/pages/review_page/widgets/footer.dart';
import 'package:papyrusphotobox/features/editing/view/pages/review_page/widgets/uploading_dialog.dart';
import 'package:papyrusphotobox/features/editing/view/widget/editor_page_wrapper.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class ReviewPage extends ConsumerWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isUploadingAndSubmittingCanvas =
        ref.watch(canvasUploadAndSubmissionViewmodelProvider).isLoading;

    return EditorPageWrapper(
      child: Stack(
        fit: StackFit.expand,
        children: [
          PageWrapper(
            padding: const EdgeInsets.all(30).h,
            child: Column(
              spacing: 30.h,
              children: [
                const EditorHeader(),
                const Expanded(child: CanvasView(viewMode: true)),
                const Footer(),
              ],
            ),
          ),
          if (isUploadingAndSubmittingCanvas) const UploadingDialog(),
        ],
      ),
    );
  }
}

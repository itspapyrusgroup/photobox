import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:papyrusphotobox/features/editing/view/pages/review_page/widgets/uploading_dialog.dart';
import 'package:papyrusphotobox/features/editing/view/widget/session_timeout_dialog.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class EditorPageWrapper extends ConsumerWidget {
  const EditorPageWrapper({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSessionActive =
        ref.watch(editingViewmodelProvider.select((v) => v.isSessionActive));
    final isUploadingAndSubmittingCanvas =
        ref.watch(canvasUploadAndSubmissionViewmodelProvider).isLoading;

    return Stack(
      fit: StackFit.expand,
      children: [
        child,
        if (!isSessionActive) const SessionTimeoutDialog(),
        if (isUploadingAndSubmittingCanvas) const UploadingDialog(),
      ],
    );
  }
}

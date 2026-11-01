import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/async_value_widget.dart';
import 'package:papyrusphotobox/core/widgets/fullscreen_progress_indicator.dart';
import 'package:papyrusphotobox/core/widgets/my_card.dart';
import 'package:papyrusphotobox/core/widgets/themed_button.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

/// Returns true if submission is success, otherwise returns false. Will start submitting immediately.
Future<T?> showPhotoSubmissionDialog<T>(BuildContext context) {
  return showDialog<T>(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: .2),
    builder: (ctx) => PhotoSubmissionDialog(onSubmitted: ctx.pop),
  );
}

class PhotoSubmissionDialog extends ConsumerStatefulWidget {
  const PhotoSubmissionDialog({
    super.key,
    required this.onSubmitted,
  });

  final void Function(bool isSuccess)? onSubmitted;

  @override
  ConsumerState<PhotoSubmissionDialog> createState() =>
      _PhotoSubmissionDialogState();
}

class _PhotoSubmissionDialogState extends ConsumerState<PhotoSubmissionDialog> {
  bool isInit = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _submit());
  }

  Future<void> _submit() async {
    // This fixes race condition which causes the initial UI showing data state
    // instead of loading state.
    await Future.delayed(const Duration(milliseconds: 100));

    setState(() => isInit = false);
    final res = await ref
        .read(photoSubmissionViewmodelProvider.notifier)
        .submitPhotos();
    return widget.onSubmitted?.call(res.isRight());
  }

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      titlePadding: EdgeInsets.zero,
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.zero,
      elevation: 0,
      backgroundColor: Colors.transparent,
      children: [
        SizedBox(
          width: 640.h,
          child: MyCard(
            padding: const EdgeInsets.symmetric(
              horizontal: 125.5,
              vertical: 50,
            ).h,
            child: AsyncValueWidget(
              value: ref.watch(photoSubmissionViewmodelProvider),
              refreshAction: null,
              error: (error, stackTrace, defaultWidget) => _SubmissionFailed(
                errorWidget: defaultWidget,
                onPressed: _submit,
              ),
              loading: (_) => const _Submitting(),
              data: (_) =>
                  isInit ? const _Submitting() : const _SubmissionSuccess(),
            ),
          ),
        ),
      ],
    );
  }
}

class _Submitting extends StatelessWidget {
  const _Submitting();

  @override
  Widget build(BuildContext context) {
    return const FullscreenProgressIndicator(text: 'Saving photos...');
  }
}

class _SubmissionFailed extends StatelessWidget {
  const _SubmissionFailed({
    required this.errorWidget,
    this.onPressed,
  });

  final Widget errorWidget;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Uhh ohh!",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: MyColors.lightWisteria,
            fontSize: 48.h,
            fontWeight: FontWeight.w700,
          ),
        ),
        errorWidget,
        ThemedButton.primary(title: 'RETRY SAVE', onPressed: onPressed),
      ],
    );
  }
}

class _SubmissionSuccess extends StatelessWidget {
  const _SubmissionSuccess();

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 30.h,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Yiippyy!",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: MyColors.lightWisteria,
            fontSize: 48.h,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          'Photos saved! You will be redirected to the next page shortly. If you are not redirected within 20 seconds, please contact support.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: MyColors.bandicoot,
            fontSize: 20.h,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

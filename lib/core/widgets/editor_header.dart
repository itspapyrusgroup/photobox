import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/layout.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/constants/studio_colors.dart';
import 'package:papyrusphotobox/core/widgets/editor_stepper.dart';
import 'package:papyrusphotobox/core/widgets/minutes_seconds_timer.dart';
import 'package:papyrusphotobox/features/editing/viewmodel/editing_viewmodel.dart';

class EditorHeader extends ConsumerWidget {
  const EditorHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (
      remainingSessionSeconds,
      isSessionTimeExtended
    ) = ref.watch(editingViewmodelProvider
        .select((v) => (v.remainingSessionSeconds, v.isSessionTimeExtended)));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10).h,
      decoration: BoxDecoration(
        borderRadius: radiiBig,
        color: MyColors.white,
        border: Border.all(color: StudioColors.line, width: 1.5),
      ),
      child: Row(
        spacing: 30.h,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: EditorStepper(),
            ),
          ),
          MinutesSecondsTimer(
            seconds: remainingSessionSeconds,
            showExtraTimeLable: isSessionTimeExtended,
          ),
        ],
      ),
    );
  }
}

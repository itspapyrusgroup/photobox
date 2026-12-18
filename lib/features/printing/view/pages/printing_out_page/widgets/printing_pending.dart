import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:papyrusphotobox/core/constants/my_colors.dart';
import 'package:papyrusphotobox/core/widgets/inline_progress_indicator.dart';
import 'package:papyrusphotobox/features/printing/view/pages/printing_out_page/widgets/print_out_preview_card.dart';
import 'package:papyrusphotobox/features/printing/viewmodel/printing_viewmodel.dart';

class PrintingPending extends ConsumerWidget {
  const PrintingPending({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(
        printingViewmodelProvider.select((v) => v.photosPrintRequest.photos));

    return Column(
      spacing: 30.h,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 85).h,
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 30.h,
              children: photos
                  .map((e) => PrintOutPreviewCard(imagePath: e.photoUrl))
                  .toList(),
            ),
          ),
        ),
        InlineProgressIndicator(size: 100.h),
        Text(
          'Sedang mencetak...',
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
